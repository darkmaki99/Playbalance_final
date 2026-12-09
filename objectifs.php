<?php
require __DIR__ . '/inc/init.php';

$profil = exiger_profil();
$tz = fuseau($profil);
$aujourdhui = aujourdhui($tz);
$erreur = '';

if (est_post()) {
    verifier_formulaire();
    $action = champ('action');

    if ($action === 'basculer') {
        basculer_objectif($profil['id'], champ('id'));
        rediriger('objectifs.php?info=' . (champ('actif') === '1' ? 'pause' : 'reactive'));
    }
    if ($action === 'supprimer') {
        supprimer_objectif($profil['id'], champ('id'));
        rediriger('objectifs.php?info=supprime');
    }

    // Ajout : la valeur est saisie différemment selon le type, mais toujours stockée en minutes
    $type = champ('type');
    $date_debut = champ('date_debut');
    $date_fin = champ('date_fin') ?: null;
    $valeur = 0;
    if ($type === 'max_par_semaine') {
        $valeur = (int) round((float) str_replace(',', '.', champ('heures_semaine')) * 60);
        if ($valeur <= 0 || $valeur > 7 * 24 * 60) $erreur = "Indique un nombre d'heures par semaine valide.";
    } elseif ($type === 'pas_apres_heure') {
        if (preg_match('/^(\d{2}):(\d{2})$/', champ('heure_limite'), $m) && (int) $m[1] < 24 && (int) $m[2] < 60) {
            $valeur = (int) $m[1] * 60 + (int) $m[2];
            if ($valeur === 0) $valeur = 24 * 60; // minuit
        } else {
            $erreur = 'Indique une heure limite valide.';
        }
    } elseif ($type === 'pause_toutes_les') {
        $valeur = (int) champ('minutes_pause');
        if ($valeur < 10 || $valeur > 600) $erreur = 'La pause doit revenir toutes les 10 à 600 minutes.';
    } else {
        $erreur = "Choisis un type d'objectif.";
    }
    if (!$erreur && !preg_match('/^\d{4}-\d{2}-\d{2}$/', $date_debut)) $erreur = 'La date de début est invalide.';
    if (!$erreur && $date_fin && (!preg_match('/^\d{4}-\d{2}-\d{2}$/', $date_fin) || $date_fin < $date_debut)) {
        $erreur = 'La date de fin doit être après la date de début.';
    }
    if (!$erreur) {
        ajouter_objectif($profil['id'], $type, $valeur, $date_debut, $date_fin);
        rediriger('objectifs.php?info=ajoute');
    }
}

$messages = ['ajoute' => 'Objectif créé.', 'pause' => 'Objectif mis en pause.', 'reactive' => 'Objectif réactivé.', 'supprime' => 'Objectif supprimé.'];
$message = $messages[param('info')] ?? '';
$objectifs = lister_objectifs($profil['id']);

debut_page('Mes objectifs', $profil, 'objectifs.php');
?>
<?= $erreur ? bandeau('erreur', $erreur) : '' ?>
<?= $message ? bandeau('ok', $message) : '' ?>

<div class="grille-3-2">
    <section>
        <?php if (!$objectifs): ?>
            <div class="carte vide">Pas encore d'objectif. Commence petit : par exemple 1 h de moins que ta semaine habituelle.</div>
        <?php else: ?>
            <ul class="pile">
                <?php foreach ($objectifs as $o):
                    $actuel = objectif_en_vigueur($o, $aujourdhui); ?>
                    <li class="carte objectif">
                        <div class="grandit">
                            <p class="gras"><?= e(decrire_objectif($o)) ?></p>
                            <p class="doux petit">
                                Depuis le <?= formater_jour($o['date_debut']) ?><?= $o['date_fin'] ? " jusqu'au " . formater_jour($o['date_fin']) : ', sans date de fin' ?>
                            </p>
                        </div>
                        <span class="pastille <?= $actuel ? '' : 'grise' ?>"><?= $actuel ? 'En cours' : ($o['actif'] ? 'Hors période' : 'En pause') ?></span>
                        <div class="actions">
                            <form method="post">
                                <?= champ_csrf() ?>
                                <input type="hidden" name="action" value="basculer">
                                <input type="hidden" name="id" value="<?= e($o['id']) ?>">
                                <input type="hidden" name="actif" value="<?= $o['actif'] ? '1' : '0' ?>">
                                <button class="bouton-discret"><?= $o['actif'] ? 'Mettre en pause' : 'Réactiver' ?></button>
                            </form>
                            <form method="post">
                                <?= champ_csrf() ?>
                                <input type="hidden" name="action" value="supprimer">
                                <input type="hidden" name="id" value="<?= e($o['id']) ?>">
                                <button class="bouton-danger">Supprimer</button>
                            </form>
                        </div>
                    </li>
                <?php endforeach; ?>
            </ul>
        <?php endif; ?>
    </section>

    <form method="post" class="carte pile" id="formulaire-objectif">
        <?= champ_csrf() ?>
        <input type="hidden" name="action" value="ajouter">
        <h2 class="titre-carte">Nouvel objectif</h2>
        <div>
            <label for="type" class="etiquette">Type</label>
            <select id="type" name="type" class="champ">
                <?php foreach (LIBELLES_OBJECTIF as $cle => $libelle): ?>
                    <option value="<?= $cle ?>"><?= e($libelle) ?></option>
                <?php endforeach; ?>
            </select>
        </div>
        <!-- Un seul de ces trois blocs est visible, selon le type choisi (voir assets/app.js) -->
        <div data-type="max_par_semaine">
            <label for="heures_semaine" class="etiquette">Heures maximum par semaine</label>
            <input id="heures_semaine" name="heures_semaine" type="number" min="0.5" max="168" step="0.5" value="5" class="champ">
        </div>
        <div data-type="pas_apres_heure">
            <label for="heure_limite" class="etiquette">Heure limite</label>
            <input id="heure_limite" name="heure_limite" type="time" value="23:00" class="champ">
        </div>
        <div data-type="pause_toutes_les">
            <label for="minutes_pause" class="etiquette">Une pause toutes les… (minutes)</label>
            <input id="minutes_pause" name="minutes_pause" type="number" min="10" max="600" step="5" value="60" class="champ">
        </div>
        <div class="grille-2">
            <div>
                <label for="date_debut" class="etiquette">À partir du</label>
                <input id="date_debut" name="date_debut" type="date" value="<?= e($aujourdhui) ?>" required class="champ">
            </div>
            <div>
                <label for="date_fin" class="etiquette">Jusqu'au (facultatif)</label>
                <input id="date_fin" name="date_fin" type="date" class="champ">
            </div>
        </div>
        <div><button class="bouton">Créer l'objectif</button></div>
    </form>
</div>
<?php fin_page($profil); ?>
