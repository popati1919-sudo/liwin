# Liwin

Distribution live Debian 12 pour PC x86-64, avec un bureau Xfce en français inspiré de Windows 11. La barre centrée regroupe le menu, les fenêtres et l’horloge. Les applications Linux fonctionnent directement. Wine fournit la compatibilité Windows 32 et 64 bits.

La [dernière version publique](https://github.com/popati1919-sudo/liwin/releases/latest) fournit l’ISO directement. Au démarrage de la session Live, « Bienvenue dans Liwin » propose une copie vérifiée des dossiers sélectionnés sur un disque USB distinct. Répéter pour chaque volume et dossier à conserver. Pour un volume BitLocker inaccessible, sauvegarder depuis Windows. Le contenu uniquement en ligne, les programmes installés et les cibles externes des liens demandent un traitement séparé.

Dans Actions → ISO Liwin, ouvrir une compilation réussie et télécharger l’artefact `Liwin-amd64`. Extraire le ZIP pour obtenir l’ISO. Pour un premier essai, démarrer une machine virtuelle sur cette ISO. En session live, les installations et modifications disparaissent au redémarrage.

Un double-clic sur EXE, MSI, BAT ou CMD propose de lancer le fichier. Wine utilise les droits de la session Linux. Les commandes propres à certains composants Windows peuvent échouer. Les pilotes SYS et les logiciels qui exigent un pilote Windows ne sont pas pris en charge. PDF, images, textes et documents bureautiques s’ouvrent avec leurs applications Linux.

Compilation locale sur Debian 12 amd64 en administrateur dans un dossier de travail dédié : installer `live-build`, `debootstrap`, `xorriso`, `isolinux` et `squashfs-tools`, puis lancer `bash build.sh`.

## Remplacer Windows 11 par Liwin

1. Sauvegarder les fichiers à conserver sur un support externe, vérifier la sauvegarde et débrancher ce support. Si le PC contient plusieurs disques et qu’un seul doit être remplacé, débrancher si possible les autres disques.
2. Écrire l’ISO sur une clé USB avec Rufus, puis démarrer le PC sur l’entrée UEFI de cette clé. La création de la clé en efface le contenu.
3. Choisir d’abord la session Live pour vérifier l’affichage, le réseau et les périphériques. Redémarrer sur la clé et choisir Install dans le menu de démarrage.
4. Dans le partitionnement assisté, choisir « Utiliser un disque entier ». Identifier le disque Windows par son modèle et sa capacité. Les lettres C: et F: peuvent désigner deux partitions du même disque. Toutes les partitions du disque sélectionné seront effacées, y compris une éventuelle partition de récupération.
5. Vérifier le résumé des partitions avant de confirmer l’écriture sur le disque. Terminer l’installation, retirer la clé à la demande et redémarrer sur le disque interne. Les fichiers créés dans Liwin installé restent après redémarrage.

## Steam et pilotes graphiques

Sur Liwin installé, ouvrez **Applications et pilotes Liwin** dans le menu. Steam télécharge son client Linux au premier lancement. Le choix NVIDIA vérifie que Debian recommande le pilote standard, installe le module et ses bibliothèques 32 bits et accompagne l’enregistrement de la clé si Secure Boot est actif. Le choix Intel ou AMD installe les bibliothèques Mesa et Vulkan. Le catalogue Synaptic permet de trouver les autres logiciels Debian. Les installations demandent une connexion Internet et une autorisation administrateur. La compatibilité des jeux et du matériel dépend de leur modèle et de leurs exigences.
