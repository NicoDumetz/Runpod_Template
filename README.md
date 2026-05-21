# Runpod Docker Template

Petit template Docker pour lancer un environnement Python/PyTorch sur
[Runpod](https://www.runpod.io/).

L'image part de `runpod/pytorch:2.4.0-py3.11-cuda12.4.1-devel-ubuntu22.04`,
installe les dependances Python de `requirements.txt`, puis ouvre un shell dans
`/workspace`.

## Contenu

- `Dockerfile` : image Runpod basee sur PyTorch, CUDA 12.4 et Python 3.11.
- `requirements.txt` : dependances Python a installer dans l'image.
- `.dockerignore` : fichiers locaux exclus du build Docker.

## Build local

```bash
docker build -t runpod-template .
```

## Test local

```bash
docker run --rm -it --gpus all runpod-template
```

Si Docker n'a pas acces au GPU local, retire `--gpus all` pour tester le
demarrage simple de l'image.

## Push vers un registry

Remplace `your-registry/your-image:tag` par le nom de ton image Docker Hub, GHCR
ou autre registry.

```bash
docker tag runpod-template your-registry/your-image:tag
docker push your-registry/your-image:tag
```

## Utilisation Runpod

1. Build et push l'image vers un registry accessible par Runpod.
2. Cree un template Runpod avec cette image Docker.
3. Dans les ports exposes du template, active le port TCP `22` pour SSH.
4. Ajoute une variable d'environnement `PUBLIC_KEY` avec ta cle SSH publique.
   Exemple :

   ```text
   PUBLIC_KEY=ssh-ed25519 AAAA... ton-email@example.com
   ```

5. Lance un pod depuis le template.
6. Connecte-toi en SSH avec les informations donnees par Runpod.
7. Travaille dans `/workspace`.

## Modifier les dependances

Ajoute ou retire les paquets Python dans `requirements.txt`, puis rebuild
l'image.
