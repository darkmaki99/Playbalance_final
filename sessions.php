<?php
require __DIR__ . '/inc/init.php';

$profil = exiger_profil();
$tz = fuseau($profil);

// Suppression (bouton « Supprimer » de la liste)
if (est_post()) {
    verifier_formulaire();
    supprimer_session($profil['id'], champ('id'));
    rediriger('sessions.php?info=supprimee');
}

$messages = [
    'ajoutee' => ['ok', 'Session ajoutée.'],
    'modifiee' => ['ok', 'Session modifiée.'],
    'supprimee' => ['ok', 'Session supprimée.'],
    'ajoutee-chevauchement' => ['alerte', "Session ajoutée, mais attention : elle chevauche une autre session. Vérifie que ce n'est pas un doublon."],
    'modifiee-chevauchement' => ['alerte', "Session modifiée, mais attention : elle chevauche une autre session. Vérifie que ce n'est pas un doublon."],
];
$message = $messages[param('info')] ?? null;

// Recherche
$recherche = mb_substr(param('q'), 0, 60);
$periode = in_array(param('periode'), ['semaine', 'mois'], true) ? param('periode') : 'tout';
$depuis = match ($periode) {
    'semaine' => debut_semaine($tz),
    'mois' => debut_mois($tz),
    default => null,
};
$sessions = lister_sessions($profil['id'], $recherche, $depuis);
$total = array_sum(array_map(fn ($s) => duree_minutes($s['debut'], $s['fin']), $sessions));
$filtre_actif = $recherche !== '' || $periode !== 'tout';

debut_page('Mes sessions de jeu', $profil, 'sessions.php');
?>
<?= $message ? bandeau($message[0], $message[1]) : '' ?>

<div class="barre-outils">
    <form method="get" class="recherche" role="search">
        <div class="grandit">
            <label for="q" class="etiquette">Rechercher un jeu</label>
            <input id="q" name="q" value="<?= e($recherche) ?>" placeholder="ex. fort" class="champ">
        </div>
        <div>
            <label for="periode" class="etiquette">Période</label>
            <select id="periode" name="periode" class="champ">
                <option value="tout">Tout</option>
                <option value="semaine" <?= $periode === 'semaine' ? 'selected' : '' ?>>Cette semaine</option>
                <option value="mois" <?= $periode === 'mois' ? 'selected' : '' ?>>Ce mois-ci</option>
            </select>
        </div>
        <button class="bouton-secondaire">Rechercher</button>
        <?php if ($filtre_actif): ?><a href="sessions.php" class="lien">Effacer</a><?php endif; ?>
    </form>
    <a href="session.php" class="bouton">+ Ajouter une session</a>
</div>

<?php if ($sessions): ?>
    <p class="doux petit"><?= count($sessions) ?> session<?= count($sessions) > 1 ? 's' : '' ?> · <?= formater_duree($total) ?> au total</p>
    <ul class="liste">
        <?php foreach ($sessions as $s): ?>
            <li>
                <?= jaquette($s['nom_jeu'], $s['image_url']) ?>
                <div class="grandit tronque">
                    <p class="gras"><?= e($s['nom_jeu']) ?></p>
                    <p class="doux petit">
                        <?= e($s['plateforme']) ?> · <?= formater_date_heure($s['debut'], $tz) ?>
                        <?php if ($s['source'] === 'auto'): ?><span class="pastille">auto</span><?php endif; ?>
                    </p>
                </div>
                <span class="duree"><?= formater_duree(duree_minutes($s['debut'], $s['fin'])) ?></span>
                <div class="actions">
                    <?php if ($s['source'] === 'manuel'): ?>
                        <a href="session.php?id=<?= e($s['id']) ?>" class="bouton-discret">Modifier</a>
                    <?php endif; ?>
                    <form method="post">
                        <?= champ_csrf() ?>
                        <input type="hidden" name="id" value="<?= e($s['id']) ?>">
                        <button class="bouton-danger" aria-label="Supprimer la session <?= e($s['nom_jeu']) ?>">Supprimer</button>
                    </form>
                </div>
            </li>
        <?php endforeach; ?>
    </ul>
<?php else: ?>
    <div class="carte vide">
        <?= $filtre_actif ? 'Aucune session ne correspond à ta recherche.' : "Aucune session pour l'instant. Ajoute ta première !" ?>
    </div>
<?php endif; ?>
<?php fin_page($profil); ?>
