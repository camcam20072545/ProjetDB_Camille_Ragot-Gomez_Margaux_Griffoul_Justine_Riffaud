-- use ctf;

-- =====================================================================
-- Script d'insertion : plateforme CTF (MySQL / MariaDB)
-- Ordre : tables sans clé étrangère -> tables dépendantes
-- Les mots de passe sont stockés sous forme de hash SHA-256 (SHA2(...,256))
-- =====================================================================

SET NAMES utf8mb4;

-- =====================================================================
-- 1. EQUIPE (10 équipes, capitaine = joueur existant de l'équipe)
-- =====================================================================
INSERT INTO Equipe (nom_equipe, capitaine) VALUES
('Root Rangers',      'r00t_ranger'),
('Null Pointers',     'n0ll_ptr'),
('Packet Pirates',    'pcap_pirate'),
('Zero Day Hunters',  'zero_hunter'),
('Cipher Wolves',     'cipher_wolf'),
('Binary Ninjas',     'bin_ninja'),
('Shell Shockers',    'shell_shock'),
('Red Team Rebels',   'red_rebel'),
('Stack Smashers',    'stack_smash'),
('Kernel Panic',      'kernel_panic');

-- =====================================================================
-- 2. DOMAINE (10 domaines)
-- =====================================================================
INSERT INTO Domaine (nom_domaine) VALUES
('Web'),
('Cryptographie'),
('Forensic'),
('Reverse Engineering'),
('Pwn'),
('OSINT'),
('Stéganographie'),
('Réseau'),
('Mobile'),
('Hardware');

-- =====================================================================
-- 3. ORGANISATEUR (30 lignes)
-- =====================================================================
INSERT INTO Organisateur (pseudo, email, date_inscription, pays, mot_de_passe) VALUES
('ctf_master',     'ctf.master@ctf-orga.org',     '2023-01-15', 'France',     SHA2('Org#ctf_master!23', 256)),
('pentest_paul',   'paul.pentest@ctf-orga.org',   '2023-02-03', 'France',     SHA2('Org#pentest_paul!23', 256)),
('blue_beacon',    'blue.beacon@ctf-orga.org',    '2023-02-20', 'Canada',     SHA2('Org#blue_beacon!23', 256)),
('sec_sophie',     'sophie.sec@ctf-orga.org',     '2023-03-11', 'Belgique',   SHA2('Org#sec_sophie!23', 256)),
('ethical_enzo',   'enzo.ethical@ctf-orga.org',   '2023-03-29', 'Italie',     SHA2('Org#ethical_enzo!23', 256)),
('crypto_clara',   'clara.crypto@ctf-orga.org',   '2023-04-14', 'Allemagne',  SHA2('Org#crypto_clara!23', 256)),
('forensic_felix', 'felix.forensic@ctf-orga.org', '2023-05-02', 'Suisse',     SHA2('Org#forensic_felix!23', 256)),
('web_wizard',     'web.wizard@ctf-orga.org',     '2023-05-19', 'États-Unis', SHA2('Org#web_wizard!23', 256)),
('osint_olga',     'olga.osint@ctf-orga.org',     '2023-06-07', 'Pologne',    SHA2('Org#osint_olga!23', 256)),
('stego_stan',     'stan.stego@ctf-orga.org',     '2023-06-25', 'Pays-Bas',   SHA2('Org#stego_stan!23', 256)),
('mobile_mia',     'mia.mobile@ctf-orga.org',     '2023-07-13', 'Espagne',    SHA2('Org#mobile_mia!23', 256)),
('hardware_hugo',  'hugo.hardware@ctf-orga.org',  '2023-08-01', 'Portugal',   SHA2('Org#hardware_hugo!23', 256)),
('net_nadia',      'nadia.net@ctf-orga.org',      '2023-08-18', 'Maroc',      SHA2('Org#net_nadia!23', 256)),
('pwn_pierre',     'pierre.pwn@ctf-orga.org',     '2023-09-05', 'France',     SHA2('Org#pwn_pierre!23', 256)),
('rev_rosa',       'rosa.rev@ctf-orga.org',       '2023-09-22', 'Brésil',     SHA2('Org#rev_rosa!23', 256)),
('soc_simon',      'simon.soc@ctf-orga.org',      '2023-10-10', 'Royaume-Uni',SHA2('Org#soc_simon!23', 256)),
('siem_sven',      'sven.siem@ctf-orga.org',      '2023-10-27', 'Suède',      SHA2('Org#siem_sven!23', 256)),
('firewall_fatou', 'fatou.firewall@ctf-orga.org', '2023-11-14', 'Sénégal',    SHA2('Org#firewall_fatou!23', 256)),
('honeypot_hana',  'hana.honeypot@ctf-orga.org',  '2023-12-01', 'Japon',      SHA2('Org#honeypot_hana!23', 256)),
('yara_yuki',      'yuki.yara@ctf-orga.org',      '2023-12-19', 'Japon',      SHA2('Org#yara_yuki!23', 256)),
('zeroday_zoe',    'zoe.zeroday@ctf-orga.org',    '2024-01-08', 'Irlande',    SHA2('Org#zeroday_zoe!24', 256)),
('vault_victor',   'victor.vault@ctf-orga.org',   '2024-01-26', 'Luxembourg', SHA2('Org#vault_victor!24', 256)),
('token_tariq',    'tariq.token@ctf-orga.org',    '2024-02-13', 'Tunisie',    SHA2('Org#token_tariq!24', 256)),
('xss_xavier',     'xavier.xss@ctf-orga.org',     '2024-03-02', 'Canada',     SHA2('Org#xss_xavier!24', 256)),
('sqli_sofia',     'sofia.sqli@ctf-orga.org',     '2024-03-20', 'Grèce',      SHA2('Org#sqli_sofia!24', 256)),
('csrf_carlos',    'carlos.csrf@ctf-orga.org',    '2024-04-07', 'Mexique',    SHA2('Org#csrf_carlos!24', 256)),
('jwt_jonas',      'jonas.jwt@ctf-orga.org',      '2024-04-25', 'Norvège',    SHA2('Org#jwt_jonas!24', 256)),
('ldap_lars',      'lars.ldap@ctf-orga.org',      '2024-05-13', 'Danemark',   SHA2('Org#ldap_lars!24', 256)),
('tls_tomasz',     'tomasz.tls@ctf-orga.org',     '2024-05-31', 'Pologne',    SHA2('Org#tls_tomasz!24', 256)),
('dns_dmitri',     'dmitri.dns@ctf-orga.org',     '2024-06-18', 'Roumanie',   SHA2('Org#dns_dmitri!24', 256));

-- =====================================================================
-- 4. JOUEUR (30 lignes, 3 joueurs par équipe)
-- =====================================================================
INSERT INTO Joueur (pseudo, email, date_inscription, mot_de_passe, pays) VALUES
-- Root Rangers
('r00t_ranger',   'r00t.ranger@mailbox.fr',      '2024-11-03', SHA2('Jr#r00t_ranger!1', 256),   'France'),
('sudo_sam',      'sam.sudo@mailbox.uk',         '2024-11-10', SHA2('Jr#sudo_sam!1', 256),      'Royaume-Uni'),
('chmod777',      'chmod777@mailbox.be',         '2024-11-15', SHA2('Jr#chmod777!1', 256),      'Belgique'),
-- Null Pointers
('n0ll_ptr',      'null.ptr@mailbox.de',         '2024-10-02', SHA2('Jr#n0ll_ptr!1', 256),      'Allemagne'),
('segfault_sara', 'sara.segfault@mailbox.pl',    '2024-10-12', SHA2('Jr#segfault_sara!1', 256), 'Pologne'),
('malloc_max',    'max.malloc@mailbox.nl',       '2024-10-20', SHA2('Jr#malloc_max!1', 256),    'Pays-Bas'),
-- Packet Pirates
('pcap_pirate',   'pcap.pirate@mailbox.es',      '2024-09-05', SHA2('Jr#pcap_pirate!1', 256),   'Espagne'),
('wire_shark',    'wire.shark@mailbox.pt',       '2024-09-18', SHA2('Jr#wire_shark!1', 256),    'Portugal'),
('syn_flood',     'syn.flood@mailbox.it',        '2024-09-25', SHA2('Jr#syn_flood!1', 256),     'Italie'),
-- Zero Day Hunters
('zero_hunter',   'zero.hunter@mailbox.us',      '2024-08-14', SHA2('Jr#zero_hunter!1', 256),   'États-Unis'),
('cve_seeker',    'cve.seeker@mailbox.ca',       '2024-08-22', SHA2('Jr#cve_seeker!1', 256),    'Canada'),
('exploit_eva',   'eva.exploit@mailbox.se',      '2024-09-01', SHA2('Jr#exploit_eva!1', 256),   'Suède'),
-- Cipher Wolves
('cipher_wolf',   'cipher.wolf@mailbox.ch',      '2024-07-09', SHA2('Jr#cipher_wolf!1', 256),   'Suisse'),
('rsa_rider',     'rsa.rider@mailbox.in',        '2024-07-21', SHA2('Jr#rsa_rider!1', 256),     'Inde'),
('aes_ace',       'aes.ace@mailbox.jp',          '2024-08-03', SHA2('Jr#aes_ace!1', 256),       'Japon'),
-- Binary Ninjas
('bin_ninja',     'bin.ninja@mailbox.jp',        '2024-06-17', SHA2('Jr#bin_ninja!1', 256),     'Japon'),
('ghidra_guru',   'ghidra.guru@mailbox.kr',      '2024-06-30', SHA2('Jr#ghidra_guru!1', 256),   'Corée du Sud'),
('rop_chain',     'rop.chain@mailbox.br',        '2024-07-12', SHA2('Jr#rop_chain!1', 256),     'Brésil'),
-- Shell Shockers
('shell_shock',   'shell.shock@mailbox.ma',      '2024-12-01', SHA2('Jr#shell_shock!1', 256),   'Maroc'),
('bash_bandit',   'bash.bandit@mailbox.tn',      '2024-12-09', SHA2('Jr#bash_bandit!1', 256),   'Tunisie'),
('reverse_rick',  'rick.reverse@mailbox.sn',     '2024-12-14', SHA2('Jr#reverse_rick!1', 256),  'Sénégal'),
-- Red Team Rebels
('red_rebel',     'red.rebel@mailbox.br',        '2024-10-28', SHA2('Jr#red_rebel!1', 256),     'Brésil'),
('phish_phry',    'phish.phry@mailbox.ca',       '2024-11-05', SHA2('Jr#phish_phry!1', 256),    'Canada'),
('lateral_lea',   'lea.lateral@mailbox.fr',      '2024-11-19', SHA2('Jr#lateral_lea!1', 256),   'France'),
-- Stack Smashers
('stack_smash',   'stack.smash@mailbox.de',      '2024-05-23', SHA2('Jr#stack_smash!1', 256),   'Allemagne'),
('heap_hero',     'heap.hero@mailbox.at',        '2024-06-02', SHA2('Jr#heap_hero!1', 256),     'Autriche'),
('canary_cat',    'canary.cat@mailbox.uk',       '2024-06-11', SHA2('Jr#canary_cat!1', 256),    'Royaume-Uni'),
-- Kernel Panic
('kernel_panic',  'kernel.panic@mailbox.us',     '2024-09-12', SHA2('Jr#kernel_panic!1', 256),  'États-Unis'),
('ring0_rita',    'rita.ring0@mailbox.es',       '2024-09-27', SHA2('Jr#ring0_rita!1', 256),    'Espagne'),
('dmesg_dan',     'dan.dmesg@mailbox.ie',        '2024-10-08', SHA2('Jr#dmesg_dan!1', 256),     'Irlande');

-- =====================================================================
-- 5. EVENEMENT (5 événements, chacun créé par un organisateur existant)
-- =====================================================================
INSERT INTO Evenement (nom_evenement, description, debut, fin, pseudo) VALUES
('Paris Hack Days 2025',
 'Compétition de printemps pour débutants et intermédiaires : web, crypto classique, forensic et OSINT.',
 '2025-03-14 18:00:00', '2025-03-16 18:00:00', 'ctf_master'),
('CyberShield CTF 2025',
 'CTF d''été orienté défense et attaque : injections, RSA, exploitation binaire, analyse réseau et mobile.',
 '2025-06-20 18:00:00', '2025-06-22 18:00:00', 'pentest_paul'),
('Nuit Blanche Cyber 2025',
 'Marathon de 48 heures avec des épreuves avancées : JWT, padding oracle, ransomware et format string.',
 '2025-09-12 18:00:00', '2025-09-14 18:00:00', 'blue_beacon'),
('Winter Exploit Cup 2026',
 'Coupe hivernale réservée aux équipes expérimentées : SSRF, courbes elliptiques, heap et tunnels DNS.',
 '2026-01-23 18:00:00', '2026-01-25 18:00:00', 'sec_sophie'),
('Spring Break the Box 2026',
 'Grand CTF de printemps : XXE, canaux auxiliaires, ROP, noyau et interception réseau.',
 '2026-04-10 18:00:00', '2026-04-12 18:00:00', 'ethical_enzo');

-- =====================================================================
-- 6. EPREUVE (30 lignes, 6 par événement ; l'auteur est un organisateur existant)
-- =====================================================================
INSERT INTO Epreuve (titre, enonce, difficulte, points, flag, nom_domaine, pseudo, nom_evenement) VALUES
-- Paris Hack Days 2025
('Cookie Monster', 'Un site de recettes stocke des informations sensibles dans ses cookies. Retrouvez le secret de l''administrateur.', 'Facile', 100, 'FLAG{c00k13_m0nst3r_4t3_4ll}', 'Web', 'ctf_master', 'Paris Hack Days 2025'),
('Caesar Salad', 'Un message chiffré avec un très vieux procédé a été intercepté. Déchiffrez-le.', 'Facile', 50, 'FLAG{ave_caesar_salad}', 'Cryptographie', 'pentest_paul', 'Paris Hack Days 2025'),
('Lost in Memory', 'Un dump mémoire d''un poste Windows compromis vous est fourni. Retrouvez le processus malveillant et son secret.', 'Moyen', 200, 'FLAG{m3m0ry_dump_r3v34l3d}', 'Forensic', 'blue_beacon', 'Paris Hack Days 2025'),
('Crack the Crackme', 'Ce programme demande une clé de licence. Trouvez-la sans avoir le code source.', 'Moyen', 250, 'FLAG{cr4ck3d_th3_cr4ckm3}', 'Reverse Engineering', 'sec_sophie', 'Paris Hack Days 2025'),
('Hidden Pixels', 'Cette image de chat cache bien plus qu''un simple animal. Cherchez dans les pixels.', 'Facile', 100, 'FLAG{h1dd3n_1n_th3_p1x3ls}', 'Stéganographie', 'ethical_enzo', 'Paris Hack Days 2025'),
('Who Am I?', 'À partir d''une photo et d''un profil public, retrouvez l''identité de la cible.', 'Facile', 75, 'FLAG{0s1nt_1s_fun}', 'OSINT', 'crypto_clara', 'Paris Hack Days 2025'),
-- CyberShield CTF 2025
('Injection Station', 'Le portail de connexion d''une compagnie ferroviaire est vulnérable. Extrayez le mot de passe de l''administrateur.', 'Moyen', 200, 'FLAG{un10n_s3l3ct_pwn3d}', 'Web', 'forensic_felix', 'CyberShield CTF 2025'),
('Weak RSA', 'Une clé publique RSA a été générée avec un exposant bien trop petit. Récupérez le message.', 'Moyen', 250, 'FLAG{sm4ll_e_big_pr0bl3m}', 'Cryptographie', 'web_wizard', 'CyberShield CTF 2025'),
('Buffer Overflow 101', 'Un service réseau copie vos données sans vérifier leur taille. Prenez le contrôle du flux d''exécution.', 'Moyen', 300, 'FLAG{0v3rfl0w_th3_st4ck}', 'Pwn', 'osint_olga', 'CyberShield CTF 2025'),
('Wireshark Wonders', 'Une capture réseau contient une session non chiffrée. Retrouvez ce qui a été transmis.', 'Facile', 100, 'FLAG{f0llow_th3_tcp_str34m}', 'Réseau', 'stego_stan', 'CyberShield CTF 2025'),
('APK Autopsy', 'Analysez cette application Android suspecte et retrouvez la clé d''API cachée.', 'Moyen', 250, 'FLAG{d3c0mp1l3d_4pk}', 'Mobile', 'mobile_mia', 'CyberShield CTF 2025'),
('Firmware Fiasco', 'Extrayez le firmware d''un routeur IoT via son port série et trouvez le compte caché.', 'Difficile', 400, 'FLAG{uart_sh3ll_0bt41n3d}', 'Hardware', 'hardware_hugo', 'CyberShield CTF 2025'),
-- Nuit Blanche Cyber 2025
('JWT Heist', 'Une API utilise des jetons JWT mal validés. Devenez administrateur.', 'Difficile', 350, 'FLAG{jwt_n0n3_4lg_4tt4ck}', 'Web', 'net_nadia', 'Nuit Blanche Cyber 2025'),
('Padding Oracle', 'Un serveur répond différemment selon la validité du bourrage. Exploitez cette fuite pour déchiffrer le secret.', 'Difficile', 450, 'FLAG{p4dd1ng_0r4cl3_wins}', 'Cryptographie', 'pwn_pierre', 'Nuit Blanche Cyber 2025'),
('Ransomware Recovery', 'Une image disque chiffrée par un rançongiciel est fournie. Retrouvez la clé en analysant les traces laissées.', 'Difficile', 400, 'FLAG{r3c0v3r3d_fr0m_th3_ruins}', 'Forensic', 'rev_rosa', 'Nuit Blanche Cyber 2025'),
('Packed Binary', 'Cet exécutable est compressé et obscurci. Décompressez-le puis trouvez le flag.', 'Difficile', 450, 'FLAG{upx_unp4ck3d}', 'Reverse Engineering', 'soc_simon', 'Nuit Blanche Cyber 2025'),
('Format String Fury', 'Un programme affiche directement votre saisie. Utilisez cette faiblesse pour lire la mémoire.', 'Difficile', 500, 'FLAG{%x_%x_l34k3d}', 'Pwn', 'siem_sven', 'Nuit Blanche Cyber 2025'),
('Geo Guess Hard', 'Retrouvez le lieu exact de prise de vue d''une photo sans métadonnées.', 'Moyen', 200, 'FLAG{f1nd_th3_l0c4t10n}', 'OSINT', 'firewall_fatou', 'Nuit Blanche Cyber 2025'),
-- Winter Exploit Cup 2026
('SSRF Snowstorm', 'Une fonction d''aperçu d''URL permet d''atteindre des ressources internes. Accédez aux métadonnées du serveur.', 'Difficile', 400, 'FLAG{ssrf_t0_m3t4d4t4}', 'Web', 'honeypot_hana', 'Winter Exploit Cup 2026'),
('Elliptic Enigma', 'Un schéma de signature sur courbe elliptique réutilise son nonce. Retrouvez la clé privée.', 'Insane', 600, 'FLAG{c0rv3_4_l4_curve}', 'Cryptographie', 'yara_yuki', 'Winter Exploit Cup 2026'),
('Heap Feast', 'Exploitez l''allocateur de mémoire dynamique de ce service pour exécuter du code.', 'Insane', 700, 'FLAG{t4ch3_p01s0n1ng}', 'Pwn', 'zeroday_zoe', 'Winter Exploit Cup 2026'),
('DNS Tunnel', 'Des données sortent du réseau via des requêtes DNS suspectes. Reconstituez-les.', 'Moyen', 250, 'FLAG{dns_tunn3l_3xf1l}', 'Réseau', 'vault_victor', 'Winter Exploit Cup 2026'),
('Audio Whispers', 'Ce fichier audio semble silencieux par moments. Examinez son spectrogramme.', 'Moyen', 200, 'FLAG{sp3ctr0gr4m_m3ss4g3}', 'Stéganographie', 'token_tariq', 'Winter Exploit Cup 2026'),
('Android Hooking', 'Contournez la vérification de licence de cette application en utilisant l''instrumentation dynamique.', 'Difficile', 450, 'FLAG{fr1d4_h00k3d}', 'Mobile', 'xss_xavier', 'Winter Exploit Cup 2026'),
-- Spring Break the Box 2026
('XXE Express', 'Un service d''import XML traite des entités externes. Lisez un fichier du serveur.', 'Moyen', 250, 'FLAG{xx3_f1l3_r34d}', 'Web', 'sqli_sofia', 'Spring Break the Box 2026'),
('Side Channel Snack', 'Analysez les traces de consommation électrique d''un microcontrôleur pour retrouver son code PIN.', 'Insane', 650, 'FLAG{p0w3r_tr4c3_4n4lys1s}', 'Hardware', 'csrf_carlos', 'Spring Break the Box 2026'),
('ROP Roulette', 'La pile n''est plus exécutable. Construisez une chaîne ROP pour obtenir un shell.', 'Difficile', 500, 'FLAG{r0p_r0ll_w1n}', 'Pwn', 'jwt_jonas', 'Spring Break the Box 2026'),
('Kernel Whispers', 'Un module noyau cache une fonctionnalité secrète. Analysez-le et déclenchez-la.', 'Insane', 700, 'FLAG{k3rn3l_m0dul3_3xp0s3d}', 'Reverse Engineering', 'ldap_lars', 'Spring Break the Box 2026'),
('Man in the Middle', 'Interceptez le trafic entre deux machines du réseau local et retrouvez les identifiants échangés.', 'Difficile', 350, 'FLAG{arp_sp00f_succ3ss}', 'Réseau', 'tls_tomasz', 'Spring Break the Box 2026'),
('Disk Detective', 'Analysez cette image disque et retrouvez le fichier supprimé qui contient le flag.', 'Moyen', 250, 'FLAG{d1sk_1m4g3_c0mpl3t3}', 'Forensic', 'dns_dmitri', 'Spring Break the Box 2026');

-- =====================================================================
-- 7. SOUMISSION (100 lignes ; titre = épreuve visée ; flag correct => resultat = TRUE)
-- =====================================================================
INSERT INTO Soumission (id_soumission, date_et_heure, flag_propose, resultat, titre, pseudo) VALUES
-- Paris Hack Days 2025
(1,  '2025-03-14 18:42:10', 'FLAG{ave_caesar_salad}', TRUE, 'Caesar Salad', 'r00t_ranger'),
(2,  '2025-03-14 18:55:31', 'FLAG{caesar_salad}', FALSE, 'Caesar Salad', 'sudo_sam'),
(3,  '2025-03-14 19:03:47', 'FLAG{ave_caesar_salad}', TRUE, 'Caesar Salad', 'n0ll_ptr'),
(4,  '2025-03-14 19:30:05', 'FLAG{0s1nt_1s_fun}', TRUE, 'Who Am I?', 'pcap_pirate'),
(5,  '2025-03-14 20:12:58', 'FLAG{cookie_monster}', FALSE, 'Cookie Monster', 'zero_hunter'),
(6,  '2025-03-14 20:44:21', 'FLAG{c00k13_m0nst3r_4t3_4ll}', TRUE, 'Cookie Monster', 'cipher_wolf'),
(7,  '2025-03-14 21:15:09', 'FLAG{0s1nt_1s_fun}', TRUE, 'Who Am I?', 'bin_ninja'),
(8,  '2025-03-14 22:01:33', 'FLAG{h1dd3n_1n_th3_p1x3ls}', TRUE, 'Hidden Pixels', 'wire_shark'),
(9,  '2025-03-15 09:20:14', 'FLAG{wrong_flag}', FALSE, 'Who Am I?', 'chmod777'),
(10, '2025-03-15 10:05:42', 'FLAG{c00k13_m0nst3r_4t3_4ll}', TRUE, 'Cookie Monster', 'sudo_sam'),
(11, '2025-03-15 11:47:26', 'FLAG{m3m0ry_dump_r3v34l3d}', TRUE, 'Lost in Memory', 'syn_flood'),
(12, '2025-03-15 13:10:50', 'FLAG{memory_dump}', FALSE, 'Lost in Memory', 'segfault_sara'),
(13, '2025-03-15 14:33:19', 'FLAG{h1dd3n_1n_th3_p1x3ls}', TRUE, 'Hidden Pixels', 'rsa_rider'),
(14, '2025-03-15 15:58:02', 'FLAG{cr4ck3d_th3_cr4ckm3}', TRUE, 'Crack the Crackme', 'cve_seeker'),
(15, '2025-03-15 17:21:37', 'FLAG{cr4ckm3}', FALSE, 'Crack the Crackme', 'ghidra_guru'),
(16, '2025-03-15 19:40:55', 'FLAG{m3m0ry_dump_r3v34l3d}', TRUE, 'Lost in Memory', 'exploit_eva'),
(17, '2025-03-15 22:14:08', 'FLAG{m3m0ry_dump_r3v34l3d}', TRUE, 'Lost in Memory', 'aes_ace'),
(18, '2025-03-16 08:30:44', 'FLAG{cr4ck3d_th3_cr4ckm3}', TRUE, 'Crack the Crackme', 'rop_chain'),
(19, '2025-03-16 10:12:29', 'FLAG{1234}', FALSE, 'Hidden Pixels', 'malloc_max'),
(20, '2025-03-16 12:45:16', 'FLAG{0s1nt_1s_fun}', TRUE, 'Who Am I?', 'aes_ace'),
-- CyberShield CTF 2025
(21, '2025-06-20 18:35:12', 'FLAG{f0llow_th3_tcp_str34m}', TRUE, 'Wireshark Wonders', 'pcap_pirate'),
(22, '2025-06-20 19:02:48', 'FLAG{tcp_stream}', FALSE, 'Wireshark Wonders', 'shell_shock'),
(23, '2025-06-20 19:50:23', 'FLAG{un10n_s3l3ct_pwn3d}', TRUE, 'Injection Station', 'r00t_ranger'),
(24, '2025-06-20 20:36:41', 'FLAG{or_1_equals_1}', FALSE, 'Injection Station', 'phish_phry'),
(25, '2025-06-20 21:22:07', 'FLAG{un10n_s3l3ct_pwn3d}', TRUE, 'Injection Station', 'zero_hunter'),
(26, '2025-06-20 23:05:59', 'FLAG{f0llow_th3_tcp_str34m}', TRUE, 'Wireshark Wonders', 'bash_bandit'),
(27, '2025-06-21 09:14:30', 'FLAG{sm4ll_e_big_pr0bl3m}', TRUE, 'Weak RSA', 'rsa_rider'),
(28, '2025-06-21 10:41:18', 'FLAG{0v3rfl0w_th3_st4ck}', TRUE, 'Buffer Overflow 101', 'stack_smash'),
(29, '2025-06-21 11:29:45', 'FLAG{buffer_overflow}', FALSE, 'Buffer Overflow 101', 'heap_hero'),
(30, '2025-06-21 12:57:03', 'FLAG{d3c0mp1l3d_4pk}', TRUE, 'APK Autopsy', 'red_rebel'),
(31, '2025-06-21 14:18:36', 'FLAG{un10n_s3l3ct_pwn3d}', TRUE, 'Injection Station', 'lateral_lea'),
(32, '2025-06-21 15:44:52', 'FLAG{0v3rfl0w_th3_st4ck}', TRUE, 'Buffer Overflow 101', 'cve_seeker'),
(33, '2025-06-21 17:03:21', 'FLAG{rsa_is_easy}', FALSE, 'Weak RSA', 'aes_ace'),
(34, '2025-06-21 20:26:14', 'FLAG{d3c0mp1l3d_4pk}', TRUE, 'APK Autopsy', 'cipher_wolf'),
(35, '2025-06-21 22:51:40', 'FLAG{uart_sh3ll_0bt41n3d}', TRUE, 'Firmware Fiasco', 'exploit_eva'),
(36, '2025-06-22 08:09:27', 'FLAG{uart_shell}', FALSE, 'Firmware Fiasco', 'sudo_sam'),
(37, '2025-06-22 09:33:58', 'FLAG{sm4ll_e_big_pr0bl3m}', TRUE, 'Weak RSA', 'canary_cat'),
(38, '2025-06-22 11:15:44', 'FLAG{0v3rfl0w_th3_st4ck}', TRUE, 'Buffer Overflow 101', 'reverse_rick'),
(39, '2025-06-22 13:02:09', 'FLAG{f0llow_th3_tcp_str34m}', TRUE, 'Wireshark Wonders', 'syn_flood'),
(40, '2025-06-22 15:47:31', 'FLAG{d3c0mp1l3d_4pk}', TRUE, 'APK Autopsy', 'heap_hero'),
-- Nuit Blanche Cyber 2025
(41, '2025-09-12 18:27:05', 'FLAG{upx_unp4ck3d}', TRUE, 'Packed Binary', 'bin_ninja'),
(42, '2025-09-12 18:58:33', 'FLAG{upx}', FALSE, 'Packed Binary', 'kernel_panic'),
(43, '2025-09-12 19:41:16', 'FLAG{f1nd_th3_l0c4t10n}', TRUE, 'Geo Guess Hard', 'n0ll_ptr'),
(44, '2025-09-12 20:30:52', 'FLAG{jwt_n0n3_4lg_4tt4ck}', TRUE, 'JWT Heist', 'zero_hunter'),
(45, '2025-09-12 21:55:08', 'FLAG{f1nd_th3_l0c4t10n}', TRUE, 'Geo Guess Hard', 'shell_shock'),
(46, '2025-09-12 23:12:47', 'FLAG{jwt_secret}', FALSE, 'JWT Heist', 'stack_smash'),
(47, '2025-09-13 09:05:21', 'FLAG{p4dd1ng_0r4cl3_wins}', TRUE, 'Padding Oracle', 'ghidra_guru'),
(48, '2025-09-13 10:38:39', 'FLAG{r3c0v3r3d_fr0m_th3_ruins}', TRUE, 'Ransomware Recovery', 'cve_seeker'),
(49, '2025-09-13 11:52:14', 'FLAG{%x_%x_l34k3d}', TRUE, 'Format String Fury', 'rop_chain'),
(50, '2025-09-13 13:20:57', 'FLAG{format_string}', FALSE, 'Format String Fury', 'ring0_rita'),
(51, '2025-09-13 14:46:03', 'FLAG{jwt_n0n3_4lg_4tt4ck}', TRUE, 'JWT Heist', 'heap_hero'),
(52, '2025-09-13 16:09:28', 'FLAG{upx_unp4ck3d}', TRUE, 'Packed Binary', 'bash_bandit'),
(53, '2025-09-13 17:33:45', 'FLAG{f1nd_th3_l0c4t10n}', TRUE, 'Geo Guess Hard', 'dmesg_dan'),
(54, '2025-09-13 19:17:11', 'FLAG{r3c0v3r3d_fr0m_th3_ruins}', TRUE, 'Ransomware Recovery', 'segfault_sara'),
(55, '2025-09-13 21:04:36', 'FLAG{padding_oracle}', FALSE, 'Padding Oracle', 'reverse_rick'),
(56, '2025-09-13 22:40:02', 'FLAG{%x_%x_l34k3d}', TRUE, 'Format String Fury', 'canary_cat'),
(57, '2025-09-14 08:15:49', 'FLAG{p4dd1ng_0r4cl3_wins}', TRUE, 'Padding Oracle', 'exploit_eva'),
(58, '2025-09-14 09:48:20', 'FLAG{jwt_n0n3_4lg_4tt4ck}', TRUE, 'JWT Heist', 'kernel_panic'),
(59, '2025-09-14 11:26:55', 'FLAG{ransomware}', FALSE, 'Ransomware Recovery', 'malloc_max'),
(60, '2025-09-14 13:51:07', 'FLAG{%x_%x_l34k3d}', TRUE, 'Format String Fury', 'bin_ninja'),
-- Winter Exploit Cup 2026
(61, '2026-01-23 18:31:44', 'FLAG{dns_tunn3l_3xf1l}', TRUE, 'DNS Tunnel', 'r00t_ranger'),
(62, '2026-01-23 19:14:09', 'FLAG{dns_tunnel}', FALSE, 'DNS Tunnel', 'lateral_lea'),
(63, '2026-01-23 20:02:35', 'FLAG{sp3ctr0gr4m_m3ss4g3}', TRUE, 'Audio Whispers', 'cipher_wolf'),
(64, '2026-01-23 21:27:18', 'FLAG{ssrf_t0_m3t4d4t4}', TRUE, 'SSRF Snowstorm', 'red_rebel'),
(65, '2026-01-23 22:49:52', 'FLAG{fr1d4_h00k3d}', TRUE, 'Android Hooking', 'ghidra_guru'),
(66, '2026-01-24 09:36:27', 'FLAG{c0rv3_4_l4_curve}', TRUE, 'Elliptic Enigma', 'rsa_rider'),
(67, '2026-01-24 10:58:03', 'FLAG{curve25519}', FALSE, 'Elliptic Enigma', 'n0ll_ptr'),
(68, '2026-01-24 12:21:40', 'FLAG{t4ch3_p01s0n1ng}', TRUE, 'Heap Feast', 'aes_ace'),
(69, '2026-01-24 13:44:16', 'FLAG{ssrf_t0_m3t4d4t4}', TRUE, 'SSRF Snowstorm', 'sudo_sam'),
(70, '2026-01-24 15:07:59', 'FLAG{dns_tunn3l_3xf1l}', TRUE, 'DNS Tunnel', 'kernel_panic'),
(71, '2026-01-24 16:30:21', 'FLAG{heap_feast}', FALSE, 'Heap Feast', 'heap_hero'),
(72, '2026-01-24 18:12:48', 'FLAG{sp3ctr0gr4m_m3ss4g3}', TRUE, 'Audio Whispers', 'chmod777'),
(73, '2026-01-24 20:55:33', 'FLAG{fr1d4_h00k3d}', TRUE, 'Android Hooking', 'bin_ninja'),
(74, '2026-01-24 23:19:07', 'FLAG{t4ch3_p01s0n1ng}', TRUE, 'Heap Feast', 'ring0_rita'),
(75, '2026-01-25 08:44:52', 'FLAG{c0rv3_4_l4_curve}', TRUE, 'Elliptic Enigma', 'segfault_sara'),
(76, '2026-01-25 10:02:26', 'FLAG{ssrf_t0_m3t4d4t4}', TRUE, 'SSRF Snowstorm', 'stack_smash'),
(77, '2026-01-25 11:37:14', 'FLAG{android}', FALSE, 'Android Hooking', 'phish_phry'),
(78, '2026-01-25 13:20:41', 'FLAG{dns_tunn3l_3xf1l}', TRUE, 'DNS Tunnel', 'canary_cat'),
(79, '2026-01-25 14:58:09', 'FLAG{sp3ctr0gr4m_m3ss4g3}', TRUE, 'Audio Whispers', 'dmesg_dan'),
(80, '2026-01-25 16:41:55', 'FLAG{fr1d4_h00k3d}', TRUE, 'Android Hooking', 'rop_chain'),
-- Spring Break the Box 2026
(81, '2026-04-10 18:22:37', 'FLAG{xx3_f1l3_r34d}', TRUE, 'XXE Express', 'zero_hunter'),
(82, '2026-04-10 19:05:14', 'FLAG{xxe}', FALSE, 'XXE Express', 'shell_shock'),
(83, '2026-04-10 19:48:50', 'FLAG{arp_sp00f_succ3ss}', TRUE, 'Man in the Middle', 'wire_shark'),
(84, '2026-04-10 21:11:26', 'FLAG{d1sk_1m4g3_c0mpl3t3}', TRUE, 'Disk Detective', 'cve_seeker'),
(85, '2026-04-10 22:36:03', 'FLAG{xx3_f1l3_r34d}', TRUE, 'XXE Express', 'red_rebel'),
(86, '2026-04-11 09:27:41', 'FLAG{r0p_r0ll_w1n}', TRUE, 'ROP Roulette', 'exploit_eva'),
(87, '2026-04-11 10:53:18', 'FLAG{rop_roulette}', FALSE, 'ROP Roulette', 'syn_flood'),
(88, '2026-04-11 12:14:55', 'FLAG{p0w3r_tr4c3_4n4lys1s}', TRUE, 'Side Channel Snack', 'cipher_wolf'),
(89, '2026-04-11 13:40:32', 'FLAG{arp_sp00f_succ3ss}', TRUE, 'Man in the Middle', 'lateral_lea'),
(90, '2026-04-11 15:02:09', 'FLAG{r0p_r0ll_w1n}', TRUE, 'ROP Roulette', 'kernel_panic'),
(91, '2026-04-11 16:25:46', 'FLAG{k3rn3l_m0dul3_3xp0s3d}', TRUE, 'Kernel Whispers', 'ring0_rita'),
(92, '2026-04-11 18:49:23', 'FLAG{xx3_f1l3_r34d}', TRUE, 'XXE Express', 'r00t_ranger'),
(93, '2026-04-11 21:07:58', 'FLAG{side_channel}', FALSE, 'Side Channel Snack', 'aes_ace'),
(94, '2026-04-12 08:33:15', 'FLAG{d1sk_1m4g3_c0mpl3t3}', TRUE, 'Disk Detective', 'bash_bandit'),
(95, '2026-04-12 09:56:42', 'FLAG{arp_sp00f_succ3ss}', TRUE, 'Man in the Middle', 'pcap_pirate'),
(96, '2026-04-12 11:18:07', 'FLAG{r0p_r0ll_w1n}', TRUE, 'ROP Roulette', 'reverse_rick'),
(97, '2026-04-12 12:41:34', 'FLAG{k3rn3l_m0dul3_3xp0s3d}', TRUE, 'Kernel Whispers', 'zero_hunter'),
(98, '2026-04-12 14:03:51', 'FLAG{0000}', FALSE, 'Disk Detective', 'chmod777'),
(99, '2026-04-12 15:29:20', 'FLAG{p0w3r_tr4c3_4n4lys1s}', TRUE, 'Side Channel Snack', 'rsa_rider'),
(100,'2026-04-12 16:52:48', 'FLAG{d1sk_1m4g3_c0mpl3t3}', TRUE, 'Disk Detective', 'dmesg_dan');

-- =====================================================================
-- 8. INDICE (20 lignes, liés à des épreuves existantes)
-- =====================================================================
INSERT INTO Indice (id_indice, texte, cout, titre) VALUES
(1,  'Regardez attentivement les cookies stockés par votre navigateur.', 10, 'Cookie Monster'),
(2,  'Le décalage utilisé est inférieur à 10.', 5, 'Caesar Salad'),
(3,  'Essayez Volatility avec le profil Windows 7.', 20, 'Lost in Memory'),
(4,  'La clé est comparée caractère par caractère : suivez la boucle.', 25, 'Crack the Crackme'),
(5,  'Un guillemet simple dans le champ identifiant provoque une erreur SQL.', 20, 'Injection Station'),
(6,  'L''exposant public vaut 3 : pensez à la racine cubique.', 30, 'Weak RSA'),
(7,  'Le décalage jusqu''à l''adresse de retour est de 72 octets.', 30, 'Buffer Overflow 101'),
(8,  'Utilisez jadx pour décompiler l''application.', 25, 'APK Autopsy'),
(9,  'Que se passe-t-il si l''algorithme du jeton est « none » ?', 35, 'JWT Heist'),
(10, 'Le serveur renvoie un code d''erreur différent selon le bourrage.', 45, 'Padding Oracle'),
(11, 'Le binaire a été compressé avec un packer très courant.', 40, 'Packed Binary'),
(12, 'Les ombres sur la photo indiquent l''heure et l''hémisphère.', 20, 'Geo Guess Hard'),
(13, 'Ciblez l''adresse 169.254.169.254.', 40, 'SSRF Snowstorm'),
(14, 'Deux signatures partagent la même valeur r.', 60, 'Elliptic Enigma'),
(15, 'Regardez du côté du cache de petits blocs (tcache).', 70, 'Heap Feast'),
(16, 'Les sous-domaines contiennent des données encodées en base32.', 25, 'DNS Tunnel'),
(17, 'Déclarez une entité de type SYSTEM pointant vers /etc/passwd.', 25, 'XXE Express'),
(18, 'Cherchez des gadgets « pop rdi ; ret » dans la libc.', 50, 'ROP Roulette'),
(19, 'Empoisonnez le cache ARP de la passerelle.', 35, 'Man in the Middle'),
(20, 'Une corrélation entre la consommation et les octets de la clé est visible.', 65, 'Side Channel Snack');

-- =====================================================================
-- 9. APPARTENIR (30 lignes : chaque joueur appartient à une équipe)
-- =====================================================================
INSERT INTO appartenir (pseudo, `date_adhésion`, nom_equipe) VALUES
('r00t_ranger',   '2025-01-05', 'Root Rangers'),
('sudo_sam',      '2025-01-06', 'Root Rangers'),
('chmod777',      '2025-01-08', 'Root Rangers'),
('n0ll_ptr',      '2025-01-10', 'Null Pointers'),
('segfault_sara', '2025-01-11', 'Null Pointers'),
('malloc_max',    '2025-01-14', 'Null Pointers'),
('pcap_pirate',   '2025-01-15', 'Packet Pirates'),
('wire_shark',    '2025-01-16', 'Packet Pirates'),
('syn_flood',     '2025-01-18', 'Packet Pirates'),
('zero_hunter',   '2025-01-20', 'Zero Day Hunters'),
('cve_seeker',    '2025-01-21', 'Zero Day Hunters'),
('exploit_eva',   '2025-01-23', 'Zero Day Hunters'),
('cipher_wolf',   '2025-01-25', 'Cipher Wolves'),
('rsa_rider',     '2025-01-26', 'Cipher Wolves'),
('aes_ace',       '2025-01-28', 'Cipher Wolves'),
('bin_ninja',     '2025-02-01', 'Binary Ninjas'),
('ghidra_guru',   '2025-02-02', 'Binary Ninjas'),
('rop_chain',     '2025-02-03', 'Binary Ninjas'),
('shell_shock',   '2025-02-04', 'Shell Shockers'),
('bash_bandit',   '2025-02-05', 'Shell Shockers'),
('reverse_rick',  '2025-02-06', 'Shell Shockers'),
('red_rebel',     '2025-02-07', 'Red Team Rebels'),
('phish_phry',    '2025-02-08', 'Red Team Rebels'),
('lateral_lea',   '2025-02-09', 'Red Team Rebels'),
('stack_smash',   '2025-02-10', 'Stack Smashers'),
('heap_hero',     '2025-02-10', 'Stack Smashers'),
('canary_cat',    '2025-02-11', 'Stack Smashers'),
('kernel_panic',  '2025-02-12', 'Kernel Panic'),
('ring0_rita',    '2025-02-12', 'Kernel Panic'),
('dmesg_dan',     '2025-02-13', 'Kernel Panic');

-- =====================================================================
-- 10. PARTICIPER (classements uniques par événement ;
--     équipes disqualifiées classées en dernier)
-- =====================================================================
INSERT INTO participer (nom_equipe, nom_evenement, date_inscription, date_disqualification, motif_disqualification, score, classement) VALUES
-- Paris Hack Days 2025
('Packet Pirates',   'Paris Hack Days 2025', '2025-02-15', NULL, NULL,  700, 1),
('Root Rangers',     'Paris Hack Days 2025', '2025-02-16', NULL, NULL,  650, 2),
('Cipher Wolves',    'Paris Hack Days 2025', '2025-02-18', NULL, NULL,  575, 3),
('Zero Day Hunters', 'Paris Hack Days 2025', '2025-02-20', NULL, NULL,  450, 4),
('Null Pointers',    'Paris Hack Days 2025', '2025-02-22', NULL, NULL,  300, 5),
('Binary Ninjas',    'Paris Hack Days 2025', '2025-02-25', NULL, NULL,  175, 6),
-- CyberShield CTF 2025
('Zero Day Hunters', 'CyberShield CTF 2025', '2025-05-10', NULL, NULL, 1250, 7),
('Stack Smashers',   'CyberShield CTF 2025', '2025-05-11', NULL, NULL, 1000, 8),
('Cipher Wolves',    'CyberShield CTF 2025', '2025-05-12', NULL, NULL,  900, 9),
('Root Rangers',     'CyberShield CTF 2025', '2025-05-14', NULL, NULL,  750, 10),
('Packet Pirates',   'CyberShield CTF 2025', '2025-05-15', NULL, NULL,  600, 11),
('Shell Shockers',   'CyberShield CTF 2025', '2025-05-18', NULL, NULL,  400, 12),
('Red Team Rebels',  'CyberShield CTF 2025', '2025-05-20', '2025-06-21', 'Partage de flags avec une autre équipe', 850, 13),
-- Nuit Blanche Cyber 2025
('Binary Ninjas',    'Nuit Blanche Cyber 2025', '2025-08-20', NULL, NULL, 1900, 14),
('Zero Day Hunters', 'Nuit Blanche Cyber 2025', '2025-08-21', NULL, NULL, 1650, 15),
('Stack Smashers',   'Nuit Blanche Cyber 2025', '2025-08-22', NULL, NULL, 1400, 16),
('Null Pointers',    'Nuit Blanche Cyber 2025', '2025-08-25', NULL, NULL, 1100, 17),
('Shell Shockers',   'Nuit Blanche Cyber 2025', '2025-08-27', NULL, NULL,  800, 18),
('Kernel Panic',     'Nuit Blanche Cyber 2025', '2025-08-30', NULL, NULL,  500, 19),
-- Winter Exploit Cup 2026
('Cipher Wolves',    'Winter Exploit Cup 2026', '2025-12-05', NULL, NULL, 2100, 20),
('Root Rangers',     'Winter Exploit Cup 2026', '2025-12-06', NULL, NULL, 1800, 21),
('Binary Ninjas',    'Winter Exploit Cup 2026', '2025-12-08', NULL, NULL, 1500, 22),
('Stack Smashers',   'Winter Exploit Cup 2026', '2025-12-10', NULL, NULL, 1200, 23),
('Null Pointers',    'Winter Exploit Cup 2026', '2025-12-12', NULL, NULL,  900, 24),
('Red Team Rebels',  'Winter Exploit Cup 2026', '2025-12-15', NULL, NULL,  600, 25),
('Kernel Panic',     'Winter Exploit Cup 2026', '2025-12-18', '2026-01-24', 'Utilisation d''un outil d''automatisation interdit', 1000, 26),
-- Spring Break the Box 2026
('Zero Day Hunters', 'Spring Break the Box 2026', '2026-03-01', NULL, NULL, 2300, 27),
('Kernel Panic',     'Spring Break the Box 2026', '2026-03-02', NULL, NULL, 2000, 28),
('Cipher Wolves',    'Spring Break the Box 2026', '2026-03-04', NULL, NULL, 1700, 29),
('Root Rangers',     'Spring Break the Box 2026', '2026-03-05', NULL, NULL, 1350, 30),
('Red Team Rebels',  'Spring Break the Box 2026', '2026-03-08', NULL, NULL, 1000, 31),
('Packet Pirates',   'Spring Break the Box 2026', '2026-03-10', NULL, NULL,  700, 32),
('Shell Shockers',   'Spring Break the Box 2026', '2026-03-12', NULL, NULL,  400, 33);

-- =====================================================================
-- 11. DEBLOQUER (indices débloqués par des équipes inscrites à l'événement concerné)
-- =====================================================================
INSERT INTO debloquer (nom_equipe, id_indice, date_deblocage) VALUES
-- Paris Hack Days 2025 (indices 1 à 4)
('Root Rangers',     1,  '2025-03-14'),
('Cipher Wolves',    1,  '2025-03-14'),
('Null Pointers',    2,  '2025-03-14'),
('Packet Pirates',   3,  '2025-03-15'),
('Binary Ninjas',    3,  '2025-03-15'),
('Zero Day Hunters', 4,  '2025-03-15'),
-- CyberShield CTF 2025 (indices 5 à 8)
('Root Rangers',     5,  '2025-06-20'),
('Shell Shockers',   5,  '2025-06-20'),
('Packet Pirates',   6,  '2025-06-21'),
('Zero Day Hunters', 7,  '2025-06-21'),
('Cipher Wolves',    8,  '2025-06-21'),
('Stack Smashers',   7,  '2025-06-22'),
-- Nuit Blanche Cyber 2025 (indices 9 à 12)
('Null Pointers',    9,  '2025-09-12'),
('Stack Smashers',   9,  '2025-09-13'),
('Zero Day Hunters', 10, '2025-09-13'),
('Kernel Panic',     10, '2025-09-13'),
('Binary Ninjas',    11, '2025-09-13'),
('Shell Shockers',   12, '2025-09-12'),
-- Winter Exploit Cup 2026 (indices 13 à 16)
('Root Rangers',     13, '2026-01-23'),
('Red Team Rebels',  13, '2026-01-24'),
('Null Pointers',    14, '2026-01-24'),
('Stack Smashers',   14, '2026-01-25'),
('Cipher Wolves',    15, '2026-01-24'),
('Binary Ninjas',    16, '2026-01-23'),
-- Spring Break the Box 2026 (indices 17 à 20)
('Root Rangers',     17, '2026-04-10'),
('Red Team Rebels',  17, '2026-04-10'),
('Packet Pirates',   18, '2026-04-11'),
('Shell Shockers',   18, '2026-04-12'),
('Zero Day Hunters', 19, '2026-04-11'),
('Kernel Panic',     19, '2026-04-11'),
('Cipher Wolves',    20, '2026-04-12');