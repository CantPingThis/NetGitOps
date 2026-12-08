# Exemple d'intention

Arbre fictif qui illustre l'ADR 0012. Toutes les adresses sont dans les plages de documentation. Le format est une proposition : il sera figé avec le modèle (ADR 0004).

```text
intent/
├── ntp.yaml                  # Global
└── emea/
    ├── dns.yaml
    └── france/
        └── paris/
            ├── ntp.yaml      # override local
            └── site-a/
                └── devices.yaml
```

Pour `sw-site-a-01`, rattaché à `emea/france/paris/site-a` :

- **NTP** vient de `emea/france/paris/ntp.yaml`. La liste de Paris remplace celle de Global en entier : le serveur 192.0.2.11 de Global n'est pas hérité.
- **DNS** vient de `emea/dns.yaml`, faute de valeur plus proche.

C'est ce que `netgitops explain --device sw-site-a-01` devra afficher.
