import os
import zipfile
import re
from pathlib import Path

# Extra
extra = ""

# Dossier courant
n0_path = Path.cwd()

# Détection si c'est un datapack individuel
is_single_datapack = (n0_path / "pack.mcmeta").exists()

# Définir la version Minecraft (mcversion) depuis le nom du dossier courant ou parent
mcversion = n0_path.parent.name if is_single_datapack else n0_path.name

def process_datapack(datapack_path):
    pack_mcmeta_path = datapack_path / "pack.mcmeta"

    if not pack_mcmeta_path.exists():
        print(f"⚠️ Aucun 'pack.mcmeta' trouvé dans {datapack_path.name}, passage au suivant...")
        return

    # Lire la ligne 4 (ligne 5 réelle) et extraire la version
    version = "UNKNOWN"
    try:
        with pack_mcmeta_path.open("r", encoding="utf-8") as f:
            lines = f.readlines()
            if len(lines) >= 5:
                line5 = lines[4]  # Ligne 5 (index 4)
                match = re.search(r"V\.[^\s\"]+", line5)
                if match:
                    version = match.group(0)
    except Exception as e:
        print(f"Erreur lors de la lecture de {pack_mcmeta_path}: {e}")

    # Nom du zip
    zip_name = f"{datapack_path.name}_{version}{extra}_mc_{mcversion}.zip"
    zip_path = n0_path / zip_name

    # Création du ZIP avec les fichiers demandés
    with zipfile.ZipFile(zip_path, 'w', zipfile.ZIP_DEFLATED) as zipf:
        # Ajouter le dossier "data" s'il existe
        data_path = datapack_path / "data"
        if data_path.exists():
            for file in data_path.rglob('*'):
                zipf.write(file, file.relative_to(datapack_path))

        # Ajouter les fichiers spécifiques
        for filename in ["README.txt", "pack.mcmeta", "pack.png"]:
            file_path = datapack_path / filename
            if file_path.exists():
                zipf.write(file_path, file_path.relative_to(datapack_path))

    print(f"✅ Fichier ZIP créé : {zip_path}")

# === Détection automatique ===

# Si un pack.mcmeta existe à la racine => mode "datapack unique"
if is_single_datapack:
    print("📦 Mode datapack individuel détecté.")
    process_datapack(n0_path)

# Sinon, boucle sur les sous-dossiers
else:
    print("📁 Mode multi-datapacks détecté.")
    for n1_path in n0_path.iterdir():
        if n1_path.is_dir():
            process_datapack(n1_path)

print("🎉 Script terminé !")
