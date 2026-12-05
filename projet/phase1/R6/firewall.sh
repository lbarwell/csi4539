#!/bin/bash
# ==============================================================================
# Script de chargement de la politique de filtrage Netfilter (iptables)
# Projet - Phase 1 : Traduction de la politique en règles à états
# ==============================================================================

# Assurer l'exécution avec les privilèges root
if [ "$EUID" -ne 0 ]; then
  echo "[-] Ce script doit être exécuté en tant que root." >&2
  exit 1
fi

echo "[*] Réinitialisation des règles et des compteurs Netfilter..."
iptables -F
iptables -X
iptables -t nat -F
iptables -t nat -X

# ------------------------------------------------------------------------------
# TRADUCTION DE LA PROPRIÉTÉ 1 : Refus par défaut (Default-Deny)
# ------------------------------------------------------------------------------
# Tout trafic non explicitement autorisé est rejeté par défaut sur les chaînes principales.
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# Permettre le trafic interne sur l'interface de boucle locale (localhost)
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT

# ------------------------------------------------------------------------------
# TRADUCTION DE LA PROPRIÉTÉ 3 : Suivi d'état (Stateful Inspection)
# ------------------------------------------------------------------------------
# Autoriser automatiquement les paquets appartenant à une connexion déjà établie ou reliée.
iptables -A FORWARD -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# ------------------------------------------------------------------------------
# TRADUCTION DE LA PROPRIÉTÉ 2 : Ouverture des seules connexions nouvelles voulues
# ------------------------------------------------------------------------------
# Exemple : Autoriser uniquement un service spécifique (ex: HTTP/TCP port 80 ou application métier) 
# depuis le réseau source 10.9.0.0/24 vers le réseau cible 192.168.60.0/24.
iptables -A FORWARD -s 10.9.0.0/24 -d 192.168.60.0/24 -p tcp --dport 80 -m conntrack --ctstate NEW -j ACCEPT

# ------------------------------------------------------------------------------
# TRADUCTION DE LA PROPRIÉTÉ 4 : Cloisonnement du trafic de contrôle
# ------------------------------------------------------------------------------
# Restreindre ou autoriser de manière contrôlée les requêtes ICMP (ex: diagnostic ping encadré).
iptables -A FORWARD -s 10.9.0.0/24 -d 192.168.60.0/24 -p icmp --icmp-type echo-request -m conntrack --ctstate NEW -j ACCEPT

# ------------------------------------------------------------------------------
# TRADUCTION DE LA PROPRIÉTÉ 5 : Traçabilité et journalisation des refus
# ------------------------------------------------------------------------------
# Journaliser les paquets bloqués sur la chaîne FORWARD avant application du DROP final,
# en limitant le taux d'écriture dans les logs pour éviter le déni de service (log flooding).
iptables -A FORWARD -m limit --limit 5/min -j LOG --log-prefix "IPTables-FORWARD-Drop: " --log-level 4
iptables -A INPUT -m limit --limit 5/min -j LOG --log-prefix "IPTables-INPUT-Drop: " --log-level 4

echo "[+] Politique Netfilter appliquée avec succès."