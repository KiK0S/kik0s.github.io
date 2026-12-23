# J'ai sorti mon premier jeu !

> Ceci est une traduction automatique qui n'a pas été vérifiée par un humain.

Avant de lire ceci, allez jouer [au vrai jeu !!!!](/grib-grab)

{% include instagram-post.html url="https://www.instagram.com/p/DZPqM-viCxk/" %}

## Mon passé de joueur

Pendant très longtemps, j'ai cru que je voulais faire des jeux. Quand j'apprenais tout juste à programmer, je pensais que c'était le sommet de la carrière d'un programmeur. C'est incroyablement cool : vous avez des graphismes, des boutons, de l'interactivité, tout bouge.

Bien sûr, une fois qu'on commence à apprendre à programmer, il s'avère que tous vos programmes sont, on ne sait trop pourquoi, des applis en console. Les frameworks, les surcouches graphiques et les moteurs sont très durs pour les débutants, donc pendant longtemps je n'ai pas vraiment essayé de programmer des jeux.

J'ai écrit mon premier projet qui ressemblait à un jeu quelque part vers la terminale. Je voulais généraliser Dual, un jeu auquel je jouais avec mon meilleur ami Petya. J'ai écrit une appli client-serveur sur des sockets en Python avec pygame. Petya a dessiné quelques textures, et on a obtenu une version desktop hilarante. L'idée, c'était qu'on puisse y jouer en créant une salle sur un réseau local.

Il s'est avéré que faire tourner un jeu sur l'ordinateur de quelqu'un d'autre, c'est... dur. J'ai trouvé un outil de packaging censé générer un exécutable avec le jeu, mais ces outils marchaient horriblement mal. Je crois que j'ai réussi à faire tourner le jeu sous Windows et Linux, parce que je pouvais tester ça sur les ordis de la maison. Petya avait un MacBook, rien ne marchait chez lui, et j'ai abandonné le projet.

![](/images/grib-grab-release-2.png)

D'ailleurs, avec l'arrivée des réseaux de neurones, j'ai tout réécrit en TypeScript en une journée, et maintenant on peut jouer au mode solo sur le web. Il est peut-être encore possible de lancer le serveur en local, mais je n'ai pas testé. Bref, le lien est [ici](https://kik0s.github.io/DfVP).

### Graphismes

Une fois à l'université, j'ai compris que le concept de la programmation de jeux me plaisait, mais que l'industrie elle-même avait l'air un peu folle. Les gens se font licencier, le crunch est énorme, et en moyenne c'est mal payé. Mais il y a quand même des problèmes sérieux et techniquement intéressants. Toutes ces maths de la 3D, c'est très cool !

Alors en deuxième année, j'ai décidé de faire mon propre petit [moteur 3D](https://kik0s.github.io/3d-framework), pour combiner mes nouvelles connaissances en algèbre linéaire avec quelque chose qui ressemblerait vraiment à un jeu 3D. En bref, j'ai fait un truc très bizarre : un moteur 3D entièrement sur le CPU, qui dessine l'écran pixel par pixel sans utiliser de shaders du tout. Il y en avait sous le capot d'une petite bibliothèque que j'utilisais, mais moi je n'utilisais que la primitive `setColor(x,y,color)`.

![](/images/grib-grab-release-1.png)

J'ai vraiment adoré creuser ce genre de choses, et je voulais essayer autre chose. Il s'est avéré qu'à la FCS, il n'y avait pas vraiment de cours orientés « visuel ». J'ai essayé de suivre un cours de la série CS50 de Harvard censé être une introduction au développement de jeux. C'était intéressant, et j'ai fait plusieurs projets, mais je n'aimais pas qu'ils arrivent tous avec beaucoup de code par défaut, ce qui faisait que je comprenais plutôt mal ce qui se passait réellement. Genre, faire bouger des images dans un framework, ce n'est pas dur, mais comment marche le framework lui-même ?

J'ai regardé des cours de vision par ordinateur et des trucs du même genre, j'ai lu un peu sur OpenGL. Je n'avais aucune connaissance systématique, mais je voulais comprendre comment marchent tous ces systèmes visuels. Alors je suis parti faire un master en AI & Advanced Visual Computing. En théorie, c'était la trajectoire optimale pour comprendre ce qu'il y avait sous le capot. Je ne vais pas refaire ici ma diatribe sur l'École polytechnique, mais ça n'en valait pas la peine ; en bref, je ne suis jamais devenu expert.

### Web

En parallèle de toutes ces aventures graphiques, je travaillais comme ingénieur logiciel, parce qu'il fallait bien manger. Je faisais surtout du backend, mais globalement j'ai eu l'occasion de faire un peu de tout. En particulier, j'ai travaillé sur du logiciel dans le navigateur, et j'ai compris que l'API du navigateur rend le partage de logiciel bien plus facile que d'assembler des binaires qu'il faut ensuite envoyer tant bien que mal vers un autre système d'exploitation. Côté inconvénients -- je ne sais pas, j'y ai réfléchi et je n'en ai trouvé aucun dans mon cas. Bon, il y en avait un : le code web s'écrit en JavaScript. Mais il s'avère que wasm, WebGL et Emscripten règlent ça depuis longtemps. Vous écrivez en C++, et ensuite ça se compile tout seul d'une manière ou d'une autre.

Et je me suis dit : ça doit bien être possible de me faire un framework qui compile à la fois en local et pour le web ? Comme ça, je pourrais partager mon petit jeu sans problème, tout en développant normalement, sur mon propre framework, en comprenant les résultats et avec mon propre outillage. Oui, on ne peut pas écrire de jeux AAA avec ça, mais à ce stade j'avais compris que ce n'était pas un choix de carrière, mais un choix de hobby.

En bref, j'ai bidouillé, assemblé un prototype en OpenGL / WebGL, et ça avait l'air de marcher. J'ai inventé mon propre ECS, qui s'est révélé assez raisonnable et agréable. J'ai une idée de jeu que j'aimerais faire, mais elle s'est avérée assez ambitieuse, et après les premiers prototypes j'ai compris que je n'arriverais pas à tenir le rythme.

## Les champignons

À un moment, Lucy a monté un drôle de prototype artistique pour un portfolio Instagram : un petit jeu avec des champignons où il faut attraper des champignons. Et je me suis dit : en fait, c'est du code très simple ; je devrais bien pouvoir le faire.

{% include carousel.html id="grib-grab-prototype" images="/images/grib-grab-release-4.mp4" alt="Prototype de Grib Grab" %}

J'ai décidé que ce devait être un _vrai_ jeu. Je voulais passer par toutes les étapes de la création : le tester correctement, expérimenter, trouver un twist intéressant, toute la checklist.

Alors je suis parti prototyper.

### Gameplay

J'ai longtemps réfléchi à ce autour de quoi construire le prototype. Évidemment, le cœur du jeu devait être simple : des champignons tombent, vous déplacez le héros et vous les attrapez. Quelques rectangles avec des images dessinées dessus. Un compteur aussi. Si un champignon tombe -- c'est fini, game over.

Très bien, mais très basique. On attrape juste tout ce qu'on voit.

Lucy a eu l'idée des potions, que j'ai ensuite renommées recettes. Le principe, c'est qu'il faut attraper exactement autant de champignons d'un type donné que la recette le demande. Ça ajoute tout de suite de la profondeur au jeu, parce qu'il faut laisser passer certains champignons pour ne pas trop remplir le panier.

Un prototype de ce genre de jeu s'assemble en une demi-journée quand l'ECS, les utilitaires de rendu et le build web sont déjà écrits. Ah, et un utilitaire de rendu de texte aussi -- freetype est une telle terreur terrifiante qu'au début c'était plus simple d'insérer les chiffres sous forme d'images.

{% include carousel.html id="grib-grab-gameplay" images="/images/grib-grab-release-5.mp4" alt="Gameplay de Grib Grab" %}

À ce stade, on peut en gros s'arrêter, publier et écrire encore un tutoriel pour Habr. Mais je voulais un _vrai_ jeu. Petit et simple peut-être, mais vrai.

### Améliorer à l'infini

Il est vite devenu clair que s'il ne faut pas attraper certains champignons parce qu'ils gâcheraient la recette, alors c'est mal aussi de les laisser tomber. On a décidé d'ajouter le tir, pour pouvoir abattre les champignons qu'on ne comptait pas ramasser. Tomber par terre, du coup, ferait perdre des vies.

C'était mieux, mais c'était toujours injouable. Les champignons apparaissaient via mon générateur aléatoire, et il pouvait joyeusement faire apparaître des champignons à différents endroits de l'écran en même temps -- et évidemment, impossible de tous les attraper ! On pouvait bien sûr rejouer le niveau en connaissant la séquence aléatoire et tirer sur l'un des deux... mais tout ça, ce sont des bidouilles.

Le problème est simple : on peut casser des champignons de loin et à l'avance avec des tirs. Mais on ne peut attraper que ce qui est à votre niveau à l'instant présent. Je voulais qu'on puisse attraper un champignon à l'avance. C'est comme ça qu'est née la mécanique du piège.

Globalement, à ce stade, le jeu était terminé du point de vue du gameplay. C'est un jeu très simple. On est partis l'essayer et on a testé, testé et testé jusqu'à en devenir bleus.

![](/images/grib-grab-release-6.jpg)

De mémoire, il a fallu ajouter ce qui suit :
- Pour que le jeu soit jouable sur téléphone, j'avais déjà un joystick et des boutons faits maison. Il s'est avéré qu'ils étaient injouables parce que trop petits, donc j'ai dû les déplacer au niveau du web et ajouter de gros boutons en emoji.
- Puisqu'il y a des boutons et qu'il y a le web, ce serait bien d'écrire partout quel bouton correspond à quoi -- et idéalement de permettre aussi de changer les touches.
- Pour avoir des raccourcis de touches, il faut un menu de paramètres.
- Pour avoir un menu de paramètres, il faut un menu principal et un menu de pause.
- Quand les champignons apparaissent, se cassent, tombent, se font manger, etc., il faut ajouter de petites secousses et des particules ; sinon il n'y a pas d'ambiance.
- Il fallait ajouter une piste audio ; sinon il n'y a pas d'ambiance.
- Et puisqu'il y a de l'audio, il fallait un curseur de volume.
- Évidemment, il fallait un tutoriel.
- Et s'il y a un tutoriel, il faut un cache navigateur pour qu'il ne s'affiche pas à chaque lancement du jeu.
- D'ailleurs, les niveaux terminés et les résultats du mode infini doivent aussi être mis en cache.
- En parlant du mode infini, il faut ajouter le partage des résultats pour obtenir l'effet Wordle.
- Et pour rendre le mode infini intéressant, tout en permettant aux amis de s'affronter, la graine aléatoire doit dépendre du jour du calendrier.

Et je passe sous silence des choses comme le calibrage des paramètres numériques : déplacement, tir, vitesses, difficulté des niveaux.

À un moment, on s'est rendu compte que tirer des balles, c'était bizarre, alors on a inventé le tir de chauves-souris. Puis une limitation très sensée est apparue d'elle-même : il n'y a que trois chauves-souris disponibles en tout, pour les pièges et pour les tirs. On leur a ajouté des temps de recharge, et elles se sont mises à revenir vers le joueur.

{% include carousel.html id="grib-grab-gameplay" images="/images/grib-grab-release-7.mp4" alt="Gameplay de Grib Grab" %}

À peu près au même moment, on a compris que trois vies, c'est une contrainte très bizarre s'il y a déjà une recette, où l'on jongle déjà entre des limitations. Après un peu de réflexion, on a compris que ce sont simplement deux modes différents : un plus facile, sans recettes et avec des vies, et un plus difficile, avec recettes et sans vies.

Il y a sans doute encore une douzaine de décisions potentielles de ce genre, mais on a décidé de s'arrêter à ce qu'on a maintenant.

### Développement actif

Au début, j'ai passé beaucoup de temps sur le moteur lui-même, à faire plein de trucs cool juste pour les laisser dans un tiroir. En général, j'avais un week-end toutes les deux semaines où je pouvais m'asseoir sérieusement pendant environ quatre heures et écrire du code. Ça a dû durer à peu près six mois au total, avec de longues pauses pour diverses quêtes annexes.

À un moment, quand le gameplay de base était prêt et qu'on avait décidé que ce serait un jeu où on attrape des champignons, il a été temps de peaufiner -- ce qui, comme vous le voyez dans la section précédente, mange 90 % de l'effort. Mon enthousiasme n'aurait jamais suffi, parce qu'il faut tout refaire en boucle une bonne dizaine de fois. Heureusement, c'est à ce moment-là que l'IA agentique est arrivée, et j'ai pris Codex Pro. J'ai arrêté d'écrire du code et j'ai commencé à prompter : j'ai réécrit la moitié du code des dépôts brouillons vers une séparation propre moteur/jeu, et construit toutes les petites fonctionnalités et améliorations des listes ci-dessus. C'était une expérience magnifique, parce que presque toutes les actions nécessaires sont complètement évidentes mais manuelles -- donc on peut réfléchir dans la journée à ce qu'il faut faire, puis, d'une seule requête, mettre l'agent au travail pendant qu'on regarde un film avec sa femme le soir.

![](/images/grib-grab-release-3.png)

Alors voilà ! J'ai fait mon premier _vrai_ jeu, et j'en suis très content. J'espère qu'un jour je terminerai d'autres projets, plus cool, sur le même moteur.

![](/images/grib-grab-release-8.png)
