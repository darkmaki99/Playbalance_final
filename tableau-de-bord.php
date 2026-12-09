<?php
require __DIR__ . '/inc/init.php';

$profil = exiger_profil();
$tz = fuseau($profil);
$maintenant = new DateTimeImmutable();

$sessions = sessions_pour_analyse($profil['id'], $maintenant->modify('-35 days'));
$a = analyser($sessions, $tz, $maintenant);

$aujourdhui = aujourdhui($tz);
$objectifs = array_values(array_filter(lister_objectifs($profil['id']), fn ($o) => objectif_en_vigueur($o, $aujourdhui)));
$objectif_hebdo = null;
$objectif_heure = null;
$autres = [];
foreach ($objectifs as $o) {
    if ($o['type'] === 'max_par_semaine' && !$objectif_hebdo) $objectif_hebdo = $o;
    elseif ($o['type'] === 'pas_apres_heure' && !$objectif_heure) $objectif_heure = $o;
    else $autres[] = $o;
}

$jours = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
$jour_actuel = (int) $maintenant->setTimezone($tz)->format('N') - 1;
$max_jour = max(60, ...$a['par_jour_cette_semaine']);

debut_page('Bonjour ' . $profil['pseudo'], $profil, 'tableau-de-bord.php');
?>
<?php if (!$sessions): ?>
    <div class="carte ligne-entre espace-bas">
        <p>Ajoute tes premières sessions pour voir apparaître tes habitudes de jeu.</p>
        <a href="session.php" class="bouton">+ Ajouter une session</a>
    </div>
<?php endif; ?>

<!-- Temps de la semaine comparé à l'objectif -->
<section class="carte espace-bas">
    <p class="doux petit">Temps de jeu cette semaine</p>
    <p class="chiffre-cle"><?= formater_duree($a['semaine']) ?></p>

    <?php if ($objectif_hebdo):
        $limite = $objectif_hebdo['valeur_minutes'];
        $ratio = $a['semaine'] / $limite;
        $depasse = $ratio > 1; ?>
        <div class="jauge" role="progressbar" aria-valuemin="0" aria-valuemax="<?= $limite ?>" aria-valuenow="<?= $a['semaine'] ?>" aria-label="Progression vers l'objectif hebdomadaire">
            <div class="jauge-remplie <?= $depasse ? 'depassee' : '' ?>" style="width: <?= round(min($ratio, 1) * 100, 1) ?>%"></div>
        </div>
        <p class="petit <?= $depasse ? 'texte-alerte' : 'doux' ?>">
            <?= $depasse
                ? '⚠ Objectif dépassé de ' . formater_duree($a['semaine'] - $limite) . ' (limite : ' . formater_duree($limite) . ')'
                : 'Il te reste ' . formater_duree($limite - $a['semaine']) . ' sur ton objectif de ' . formater_duree($limite) ?>
        </p>
    <?php else: ?>
        <p class="doux petit">Aucun objectif hebdomadaire. <a href="objectifs.php" class="lien-marque">En créer un</a></p>
    <?php endif; ?>

    <!-- Une barre par jour, une seule couleur : la hauteur suffit à lire la quantité -->
    <figure class="graphique">
        <figcaption class="cache">Temps de jeu par jour cette semaine</figcaption>
        <div class="barres">
            <?php foreach ($a['par_jour_cette_semaine'] as $i => $m): ?>
                <div class="barre-zone">
                    <span class="infobulle"><?= $jours[$i] ?> : <?= formater_duree($m) ?></span>
                    <div class="barre" role="img" aria-label="<?= $jours[$i] ?> : <?= formater_duree($m) ?>"
                         style="height: <?= $m > 0 ? 'max(' . round($m / $max_jour * 100, 1) . '%, 3px)' : '0' ?>"></div>
                </div>
            <?php endforeach; ?>
        </div>
        <div class="jours">
            <?php foreach ($jours as $i => $j): ?>
                <span class="<?= $i === $jour_actuel ? 'gras' : '' ?>"><?= $j ?></span>
            <?php endforeach; ?>
        </div>
    </figure>
</section>

<div class="grille-3-egale">
    <section class="carte">
        <h2 class="doux petit espace-bas-petit">Jeux les plus joués (30 jours)</h2>
        <?php if (!$a['top_jeux']): ?>
            <p class="doux">—</p>
        <?php else: ?>
            <ol class="classement">
                <?php $rang = 1; foreach ($a['top_jeux'] as $nom => $minutes): ?>
                    <li><span class="doux petit"><?= $rang++ ?>.</span> <span class="grandit tronque gras"><?= e($nom) ?></span> <span class="doux petit"><?= formater_duree($minutes) ?></span></li>
                <?php endforeach; ?>
            </ol>
        <?php endif; ?>
    </section>

    <section class="carte">
        <h2 class="doux petit espace-bas-petit">Moment préféré pour jouer</h2>
        <?php if ($a['tranche_favorite']): ?>
            <p class="gros gras"><?= e($a['tranche_favorite']['libelle']) ?></p>
            <p class="doux petit"><?= formater_duree($a['tranche_favorite']['minutes']) ?> sur 30 jours</p>
        <?php else: ?>
            <p class="doux">—</p>
        <?php endif; ?>
    </section>

    <section class="carte">
        <h2 class="doux petit espace-bas-petit">Jour à risque (4 semaines)</h2>
        <?php if ($a['jour_risque']): ?>
            <p class="gros gras majuscule"><?= e($a['jour_risque']['nom']) ?></p>
            <p class="doux petit">≈ <?= formater_duree($a['jour_risque']['moyenne']) ?> en moyenne ce jour-là</p>
        <?php else: ?>
            <p class="doux">—</p>
        <?php endif; ?>
    </section>
</div>

<?php if ($objectif_heure || $autres): ?>
    <section class="carte espace-haut pile-petite">
        <h2 class="doux petit">Mes autres objectifs en cours</h2>
        <?php if ($objectif_heure):
            $n = sessions_apres_heure($sessions, $tz, $objectif_heure['valeur_minutes'], $maintenant); ?>
            <p>
                <span class="gras"><?= e(decrire_objectif($objectif_heure)) ?></span> —
                <?php if ($n === 0): ?>
                    <span class="texte-marque">✓ respecté cette semaine</span>
                <?php else: ?>
                    <span class="texte-alerte">⚠ <?= $n ?> session<?= $n > 1 ? 's' : '' ?> trop tardive<?= $n > 1 ? 's' : '' ?> cette semaine</span>
                <?php endif; ?>
            </p>
        <?php endif; ?>
        <?php foreach ($autres as $o): ?>
            <p class="gras"><?= e(decrire_objectif($o)) ?></p>
        <?php endforeach; ?>
    </section>
<?php endif; ?>
<?php fin_page($profil); ?>
