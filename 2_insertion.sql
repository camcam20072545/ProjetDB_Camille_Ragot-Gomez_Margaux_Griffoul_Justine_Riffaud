-- use ctf;

INSERT INTO Equipe (nom_equipe, capitaine) VALUES
('SecOps_Nova', 'alice_sec'),
('ByteBreakers', 'mehdi_pwn'),
('CryptoKnights', 'chloe_rsa'),
('KernelPanik', 'lucas_rev'),
('ZeroDayClub', 'sora_web');

INSERT INTO Joueur (pseudo, email, date_inscription, mot_de_passe, pays) VALUES
('alice_sec', 'alice.sec@joueur.ctf', '2026-01-10', 'hash_mdp_joueur_01', 'France'),
('bob_forensic', 'bob.forensic@joueur.ctf', '2026-01-12', 'hash_mdp_joueur_02', 'France'),
('claire_osint', 'claire.osint@joueur.ctf', '2026-01-15', 'hash_mdp_joueur_03', 'Belgique'),
('mehdi_pwn', 'mehdi.pwn@joueur.ctf', '2026-01-18', 'hash_mdp_joueur_04', 'Maroc'),
('yanis_rop', 'yanis.rop@joueur.ctf', '2026-01-20', 'hash_mdp_joueur_05', 'France'),
('emma_heap', 'emma.heap@joueur.ctf', '2026-01-22', 'hash_mdp_joueur_06', 'Suisse'),
('chloe_rsa', 'chloe.rsa@joueur.ctf', '2026-02-01', 'hash_mdp_joueur_07', 'Canada'),
('hugo_ecc', 'hugo.ecc@joueur.ctf', '2026-02-03', 'hash_mdp_joueur_08', 'France'),
('lucas_rev', 'lucas.rev@joueur.ctf', '2026-02-05', 'hash_mdp_joueur_09', 'France'),
('nina_ida', 'nina.ida@joueur.ctf', '2026-02-07', 'hash_mdp_joueur_10', 'Espagne'),
('theo_ghidra', 'theo.ghidra@joueur.ctf', '2026-02-09', 'hash_mdp_joueur_11', 'France'),
('sora_web', 'sora.web@joueur.ctf', '2026-02-11', 'hash_mdp_joueur_12', 'Japon'),
('lea_sqli', 'lea.sqli@joueur.ctf', '2026-02-14', 'hash_mdp_joueur_13', 'France'),
('noah_xss', 'noah.xss@joueur.ctf', '2026-02-16', 'hash_mdp_joueur_14', 'Allemagne');

INSERT INTO Organisateur (pseudo, email, date_inscription, pays, mot_de_passe) VALUES
('orga_elena', 'elena@ctf-orga.org', '2025-11-01', 'France', 'hash_mdp_orga_01'),
('orga_marc', 'marc@ctf-orga.org', '2025-11-05', 'Belgique', 'hash_mdp_orga_02'),
('orga_ines', 'ines@ctf-orga.org', '2025-12-02', 'France', 'hash_mdp_orga_03'),
('orga_kenji', 'kenji@ctf-orga.org', '2025-12-15', 'Japon', 'hash_mdp_orga_04');

INSERT INTO Domaine (nom_domaine) VALUES
('Web'),
('Cryptographie'),
('Reverse Engineering'),
('Pwn / Exploitation'),
('Forensics');

INSERT INTO Evenement (nom_evenement, description, debut, fin, pseudo) VALUES
('EFREI_CTF_Winter', 'Competition annuelle ouverte aux equipes etudiantes.', '2026-03-01 09:00:00', '2026-03-02 18:00:00', 'orga_elena'),
('Paris_Sec_Sprint', 'Sprint intensif axé web, crypto et forensics.', '2026-04-10 14:00:00', '2026-04-11 20:00:00', 'orga_marc'),
('Open_Pwn_Cup', 'Tournoi specialise en exploitation binaire et reverse.', '2026-05-15 10:00:00', '2026-05-17 18:00:00', 'orga_ines');

INSERT INTO Epreuve (titre, enonce, difficulte, points, flag, nom_domaine, pseudo, nom_evenement) VALUES
('SQL_Vault', 'Contournez l authentification du coffre SQL.', 'Facile', 100, 'CTF{sql_bypass_ok}', 'Web', 'orga_elena', 'EFREI_CTF_Winter'),
('JWT_Forge', 'Forgez un jeton valide avec une cle faible.', 'Moyen', 250, 'CTF{jwt_none_or_weak}', 'Web', 'orga_marc', 'Paris_Sec_Sprint'),
('RSA_Twin', 'Facteurisez N a partir de deux modules lies.', 'Moyen', 300, 'CTF{rsa_common_factor}', 'Cryptographie', 'orga_elena', 'EFREI_CTF_Winter'),
('AES_Oracle', 'Exploitez le padding oracle sur le cookie.', 'Difficile', 450, 'CTF{cbc_padding_win}', 'Cryptographie', 'orga_marc', 'Paris_Sec_Sprint'),
('CrackMe_ELF', 'Retrouvez le mot de passe attendu par le binaire.', 'Facile', 150, 'CTF{strings_not_enough}', 'Reverse Engineering', 'orga_ines', 'Open_Pwn_Cup'),
('VM_Bytecode', 'Desassemblez la machine virtuelle fournie.', 'Difficile', 500, 'CTF{vm_opcode_42}', 'Reverse Engineering', 'orga_kenji', 'Open_Pwn_Cup'),
('Stack_Overflow_0', 'Ecrasez l adresse de retour sur la pile.', 'Moyen', 350, 'CTF{eip_control_done}', 'Pwn / Exploitation', 'orga_ines', 'Open_Pwn_Cup'),
('PCAP_Leak', 'Exfiltrez le fichier transmis via DNS tunneling.', 'Facile', 120, 'CTF{dns_txt_exfil}', 'Forensics', 'orga_elena', 'EFREI_CTF_Winter'),
('RAM_Dump', 'Identifiez le processus malveillant dans le dump.', 'Moyen', 280, 'CTF{hidden_pid_994}', 'Forensics', 'orga_marc', 'Paris_Sec_Sprint');

INSERT INTO Soumission (id_soumission, date_et_heure, flag_propose, resultat, titre, pseudo) VALUES
(1, '2026-03-01 09:45:00', 'CTF{admin_login}', FALSE, 'SQL_Vault', 'alice_sec'),
(2, '2026-03-01 10:05:00', 'CTF{sql_bypass_ok}', TRUE, 'SQL_Vault', 'alice_sec'),
(3, '2026-03-01 11:20:00', 'CTF{rsa_common_factor}', TRUE, 'RSA_Twin', 'bob_forensic'),
(4, '2026-03-01 14:10:00', 'CTF{dns_txt_exfil}', TRUE, 'PCAP_Leak', 'claire_osint'),
(5, '2026-04-10 15:30:00', 'CTF{jwt_expired}', FALSE, 'JWT_Forge', 'sora_web'),
(6, '2026-04-10 16:00:00', 'CTF{jwt_none_or_weak}', TRUE, 'JWT_Forge', 'lea_sqli'),
(7, '2026-04-10 18:15:00', 'CTF{cbc_padding_win}', TRUE, 'AES_Oracle', 'chloe_rsa'),
(8, '2026-04-11 09:10:00', 'CTF{pid_100}', FALSE, 'RAM_Dump', 'noah_xss'),
(9, '2026-05-15 11:00:00', 'CTF{strings_not_enough}', TRUE, 'CrackMe_ELF', 'lucas_rev'),
(10, '2026-05-15 13:40:00', 'CTF{eip_control_done}', TRUE, 'Stack_Overflow_0', 'mehdi_pwn'),
(11, '2026-05-15 15:05:00', 'CTF{segfault}', FALSE, 'Stack_Overflow_0', 'yanis_rop'),
(12, '2026-05-16 17:20:00', 'CTF{vm_opcode_42}', TRUE, 'VM_Bytecode', 'nina_ida');

INSERT INTO Indice (id_indice, texte, cout, titre) VALUES
(1, 'Testez une tautologie classique dans le champ login.', 25, 'SQL_Vault'),
(2, 'Verifiez l algorithme dans l en-tete du JWT.', 50, 'JWT_Forge'),
(3, 'Calculez le PGCD entre les modules publics.', 75, 'RSA_Twin'),
(4, 'Observez la difference entre 404 et 500 sur le dernier bloc.', 120, 'AES_Oracle'),
(5, 'Une comparaison memcmp est visible apres main.', 30, 'CrackMe_ELF'),
(6, 'Les instructions 0x10 a 0x1F gerent la pile interne.', 150, 'VM_Bytecode'),
(7, 'Desactivez ASLR uniquement en local pour valider l offset.', 80, 'Stack_Overflow_0'),
(8, 'Filtrez les requetes vers le resolveur externe.', 20, 'PCAP_Leak'),
(9, 'Comparez pslist et psscan.', 60, 'RAM_Dump');

INSERT INTO appartenir (pseudo, `date_adhésion`, nom_equipe) VALUES
('alice_sec', '2026-01-10', 'SecOps_Nova'),
('bob_forensic', '2026-01-12', 'SecOps_Nova'),
('claire_osint', '2026-01-15', 'SecOps_Nova'),
('mehdi_pwn', '2026-01-18', 'ByteBreakers'),
('yanis_rop', '2026-01-20', 'ByteBreakers'),
('emma_heap', '2026-01-22', 'ByteBreakers'),
('chloe_rsa', '2026-02-01', 'CryptoKnights'),
('hugo_ecc', '2026-02-03', 'CryptoKnights'),
('lucas_rev', '2026-02-05', 'KernelPanik'),
('nina_ida', '2026-02-07', 'KernelPanik'),
('theo_ghidra', '2026-02-09', 'KernelPanik'),
('sora_web', '2026-02-11', 'ZeroDayClub'),
('lea_sqli', '2026-02-14', 'ZeroDayClub'),
('noah_xss', '2026-02-16', 'ZeroDayClub');

INSERT INTO participer (nom_equipe, nom_evenement, date_inscription, date_disqualification, motif_disqualification, score, classement) VALUES
('SecOps_Nova', 'EFREI_CTF_Winter', '2026-02-20', NULL, NULL, 570, 1),
('CryptoKnights', 'EFREI_CTF_Winter', '2026-02-21', NULL, NULL, 420, 2),
('ByteBreakers', 'EFREI_CTF_Winter', '2026-02-22', '2026-03-02', 'Partage de flag detecte', 0, 3),
('ZeroDayClub', 'Paris_Sec_Sprint', '2026-04-01', NULL, NULL, 250, 4),
('KernelPanik', 'Paris_Sec_Sprint', '2026-04-03', NULL, NULL, 200, 5),
('ByteBreakers', 'Open_Pwn_Cup', '2026-05-01', NULL, NULL, 850, 6),
('KernelPanik', 'Open_Pwn_Cup', '2026-05-02', NULL, NULL, 650, 7),
('SecOps_Nova', 'Open_Pwn_Cup', '2026-05-05', NULL, NULL, 150, 8);

INSERT INTO debloquer (nom_equipe, id_indice, date_deblocage) VALUES
('SecOps_Nova', 1, '2026-03-01'),
('CryptoKnights', 3, '2026-03-01'),
('ZeroDayClub', 2, '2026-04-10'),
('KernelPanik', 5, '2026-05-15'),
('ByteBreakers', 7, '2026-05-15'),
('KernelPanik', 6, '2026-05-16');