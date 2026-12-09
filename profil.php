<?php
require __DIR__ . '/inc/init.php';

$profil = exiger_profil();
$erreur = '';
$ok = param('ok') === '1';

if (est_post()) {
    verifier_formulaire();
    $pseudo = champ('pseudo');
    $fuseau = champ('fuseau_horaire');
    if (mb_strlen($pseudo) < 2 || mb_strlen($pseudo) > 30) {
        $erreur = 'Le pseudo doit faire entre 2 et 30 caractères.';
    } elseif (!fuseau_valide($fuseau)) {
        $erreur = 'Fuseau horaire inconnu.';
    } else {
        modifier_profil($profil['id'], $pseudo, $fuseau);
        rediriger('profil.php?ok=1');
    }
}

$fuseaux = ['Europe/Paris', 'Europe/Brussels', 'Europe/Zurich', 'Europe/London', 'America/Montreal',
    'America/Martinique', 'America/Guadeloupe', 'Indian/Reunion', 'Pacific/Noumea',
    'Africa/Casablanca', 'Africa/Dakar', 'Africa/Abidjan'];
if (!in_array($profil['fuseau_horaire'], $fuseaux, true)) {
    array_unshift($fuseaux, $profil['fuseau_horaire']);
}

debut_page('Mon profil', $profil, 'profil.php');
?>
<?= $erreur ? bandeau('erreur', $erreur) : '' ?>
<?= $ok ? bandeau('ok', 'Profil enregistré.') : '' ?>

<div class="grille-2-1">
    <form method="post" class="carte pile">
        <?= champ_csrf() ?>
        <div>
            <label for="pseudo" class="etiquette">Pseudo</label>
            <input id="pseudo" name="pseudo" value="<?= e($profil['pseudo']) ?>" required minlength="2" maxlength="30" class="champ">
        </div>
        <div>
            <label for="fuseau" class="etiquette">Fuseau horaire</label>
            <select id="fuseau" name="fuseau_horaire" class="champ">
                <?php foreach ($fuseaux as $f): ?>
                    <option value="<?= e($f) ?>" <?= $f === $profil['fuseau_horaire'] ? 'selected' : '' ?>><?= e(str_replace('_', ' ', $f)) ?></option>
                <?php endforeach; ?>
            </select>
            <p class="aide">Sert à savoir si tu joues le matin, le soir ou la nuit, chez toi.</p>
        </div>
        <div><button class="bouton">Enregistrer</button></div>
    </form>

    <div class="carte pile petit">
        <h2 class="titre-carte">Site de test</h2>
        <p class="doux">Il n'y a pas de connexion : toutes les personnes qui ouvrent le site partagent ce joueur et ses données.</p>
    </div>
</div>
<?php fin_page($profil); ?>
