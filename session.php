<?php
// Ajouter une session (session.php) ou modifier une session (session.php?id=...)
require __DIR__ . '/inc/init.php';

$profil = exiger_profil();
$tz = fuseau($profil);
$id = param('id') ?: champ('id');
$erreur = '';

// En modification : la session doit appartenir au joueur (sinon : introuvable)
$session = null;
if ($id !== '') {
    $session = obtenir_session($profil['id'], $id);
    if (!$session) {
        http_response_code(404);
        exit('Session introuvable.');
    }
}

// Valeurs du formulaire (par défaut : il y a une heure, durée 1 h)
$v = [
    'plateforme_id' => $session['plateforme_id'] ?? '',
    'jeu_id' => $session['jeu_id'] ?? '',
    'debut' => vers_champ($session['debut'] ?? new DateTimeImmutable('-1 hour'), $tz),
    'heures' => $session ? intdiv(duree_minutes($session['debut'], $session['fin']), 60) : 1,
    'minutes' => $session ? duree_minutes($session['debut'], $session['fin']) % 60 : 0,
];

if (est_post()) {
    verifier_formulaire();

    if (champ('action') === 'supprimer' && $session) {
        supprimer_session($profil['id'], $session['id']);
        rediriger('sessions.php?info=supprimee');
    }

    $v = [
        'plateforme_id' => champ('plateforme_id'),
        'jeu_id' => champ('jeu_id'),
        'debut' => champ('debut'),
        'heures' => champ('heures'),
        'minutes' => champ('minutes'),
    ];
    $debut = depuis_champ($v['debut'], $tz);
    $heures = filter_var($v['heures'], FILTER_VALIDATE_INT, ['options' => ['min_range' => 0, 'max_range' => 24]]);
    $minutes = filter_var($v['minutes'], FILTER_VALIDATE_INT, ['options' => ['min_range' => 0, 'max_range' => 59]]);

    if ($session && $session['source'] !== 'manuel') {
        $erreur = 'Une session détectée automatiquement ne peut pas être modifiée.';
    } elseif ($v['plateforme_id'] === '' || $v['jeu_id'] === '') {
        $erreur = 'Choisis une plateforme et un jeu.';
    } elseif (!$debut) {
        $erreur = 'La date de début est invalide.';
    } elseif ($heures === false || $minutes === false) {
        $erreur = 'La durée est invalide.';
    } elseif ($heures * 60 + $minutes < 1) {
        $erreur = "La durée doit être d'au moins 1 minute.";
    } elseif ($heures * 60 + $minutes > 24 * 60) {
        $erreur = 'Une session ne peut pas dépasser 24 heures.';
    } elseif (!jeu_disponible($v['jeu_id'], $v['plateforme_id'])) {
        $erreur = "Ce jeu n'est pas disponible sur cette plateforme.";
    } else {
        $fin = $debut->modify('+' . ($heures * 60 + $minutes) . ' minutes');
        if ($fin->getTimestamp() > time() + 300) {
            $erreur = 'Une session ne peut pas se terminer dans le futur.';
        } else {
            $saisie = ['plateforme_id' => $v['plateforme_id'], 'jeu_id' => $v['jeu_id'], 'debut' => $debut, 'fin' => $fin];
            $conflit = compter_chevauchements($profil['id'], $debut, $fin, $session['id'] ?? '') > 0;
            if ($session) {
                modifier_session_manuelle($profil['id'], $session['id'], $saisie);
                rediriger('sessions.php?info=' . ($conflit ? 'modifiee-chevauchement' : 'modifiee'));
            }
            if (ajouter_session_manuelle($profil['id'], $saisie)) {
                rediriger('sessions.php?info=' . ($conflit ? 'ajoutee-chevauchement' : 'ajoutee'));
            }
            $erreur = 'Enregistrement impossible : as-tu donné ton consentement ?';
        }
    }
}

// Catalogue : pour chaque jeu, la liste des plateformes où il existe (sert au filtre en JavaScript)
$catalogue = charger_catalogue();
$plateformes_du_jeu = [];
foreach ($catalogue['disponibilites'] as $d) {
    $plateformes_du_jeu[$d['jeu_id']][] = $d['plateforme_id'];
}

debut_page($session ? 'Modifier la session' : 'Ajouter une session', $profil, 'sessions.php');
?>
<a href="sessions.php" class="retour">← Retour aux sessions</a>
<?= $erreur ? bandeau('erreur', $erreur) : '' ?>

<?php if ($session && $session['source'] === 'auto'): ?>
    <?= bandeau('alerte', 'Cette session a été détectée automatiquement : tu peux la supprimer, mais pas la modifier.') ?>
<?php else: ?>
    <form method="post" class="carte pile" id="formulaire-session">
        <?= champ_csrf() ?>
        <?php if ($session): ?><input type="hidden" name="id" value="<?= e($session['id']) ?>"><?php endif; ?>

        <div class="grille-2">
            <div>
                <label for="plateforme" class="etiquette">Plateforme</label>
                <select id="plateforme" name="plateforme_id" required class="champ">
                    <option value="" disabled <?= $v['plateforme_id'] === '' ? 'selected' : '' ?>>Choisis une plateforme</option>
                    <?php foreach ($catalogue['plateformes'] as $p): ?>
                        <option value="<?= e($p['id']) ?>" <?= $p['id'] === $v['plateforme_id'] ? 'selected' : '' ?>><?= e($p['nom']) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
            <div>
                <label for="jeu" class="etiquette">Jeu</label>
                <select id="jeu" name="jeu_id" required class="champ">
                    <option value="" disabled <?= $v['jeu_id'] === '' ? 'selected' : '' ?>>Choisis un jeu</option>
                    <?php foreach ($catalogue['jeux'] as $j): ?>
                        <option value="<?= e($j['id']) ?>"
                                data-plateformes="<?= e(implode(' ', $plateformes_du_jeu[$j['id']] ?? [])) ?>"
                                <?= $j['id'] === $v['jeu_id'] ? 'selected' : '' ?>><?= e($j['nom']) ?></option>
                    <?php endforeach; ?>
                </select>
            </div>
        </div>

        <div class="grille-3">
            <div>
                <label for="debut" class="etiquette">Début</label>
                <input id="debut" name="debut" type="datetime-local" required value="<?= e((string) $v['debut']) ?>" class="champ">
            </div>
            <div>
                <label for="heures" class="etiquette">Durée : heures</label>
                <input id="heures" name="heures" type="number" min="0" max="23" value="<?= e((string) $v['heures']) ?>" class="champ">
            </div>
            <div>
                <label for="minutes" class="etiquette">minutes</label>
                <input id="minutes" name="minutes" type="number" min="0" max="59" step="5" value="<?= e((string) $v['minutes']) ?>" class="champ">
            </div>
        </div>

        <div><button class="bouton"><?= $session ? 'Enregistrer les modifications' : 'Ajouter la session' ?></button></div>
    </form>
<?php endif; ?>

<?php if ($session): ?>
    <form method="post" class="espace-haut">
        <?= champ_csrf() ?>
        <input type="hidden" name="id" value="<?= e($session['id']) ?>">
        <input type="hidden" name="action" value="supprimer">
        <button class="bouton-danger">Supprimer cette session</button>
    </form>
<?php endif; ?>
<?php fin_page($profil); ?>
