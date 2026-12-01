-- 0003: the first list of alternatives, built by tools/alternatives/make-seed.mjs from the old
-- frontend list and tools/alternatives/curation.mjs. Do not edit by hand: change curation.mjs and
-- run the tool again. Run after 0002_alternatives.sql; running it again changes nothing.
-- An alternative whose app is not on the site is skipped (the SELECT finds no app).

-- iTunes
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b8da44eeafa8c2b789fb725c54c687e0', 'itunes', 'iTunes', 'Apple', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('itunes', 'b8da44eeafa8c2b789fb725c54c687e0', 'iTunes', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9e908ba6689eff3fdd3d9a8a4a1dfdfb', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 1 FROM apps WHERE id = 'org.fooyin.fooyin' OR slug = 'org.fooyin.fooyin' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '479582f7fe348adcaffc81ad0b6ec5b2', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 2 FROM apps WHERE id = 'org.kde.amarok' OR slug = 'org.kde.amarok' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4c3fa622f763ec818d29eeab1e1262d6', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 3 FROM apps WHERE id = 'io.bassi.Amberol' OR slug = 'io.bassi.Amberol' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e6da4dc4ba3baa6591e1d9a8ca40d876', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 4 FROM apps WHERE id = 'org.gnome.Rhythmbox3' OR slug = 'org.gnome.Rhythmbox3' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3ac04aa1b8b5b1293efc88cc333e31a7', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 5 FROM apps WHERE id = 'org.clementine_player.Clementine' OR slug = 'org.clementine_player.Clementine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '54d02ba532f2c9d1cd79cb0e5791eae7', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 6 FROM apps WHERE id = 'org.gnome.Lollypop' OR slug = 'org.gnome.Lollypop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '555390a3d898444d48a7b0d0650edaad', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 7 FROM apps WHERE id = 'org.kde.elisa' OR slug = 'org.kde.elisa' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ec6136579531bcfdc15f47d6e64059d5', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 8 FROM apps WHERE id = 'org.gnome.Music' OR slug = 'org.gnome.Music' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1dacfd1bbbd64981e07057edb477c2b9', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 9 FROM apps WHERE id = 'com.github.neithern.g4music' OR slug = 'com.github.neithern.g4music' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2da6b375d4f1d6210c0312da4b65f299', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 10 FROM apps WHERE id = 'io.github.quodlibet.QuodLibet' OR slug = 'io.github.quodlibet.QuodLibet' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3c428d56279e72298c0ba770879fa289', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 11 FROM apps WHERE id = 'org.atheme.audacious' OR slug = 'org.atheme.audacious' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a2ac3b6ef08e388161ef746ffe10f16e', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 12 FROM apps WHERE id = 'com.sayonara_player.Sayonara' OR slug = 'com.sayonara_player.Sayonara' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0e70aca57af0a3e1d12e8da1c47c058b', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 13 FROM apps WHERE id = 'ca.edestcroix.Recordbox' OR slug = 'ca.edestcroix.Recordbox' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '535e21577eccbb2b928dbb3420f0d02b', 'b8da44eeafa8c2b789fb725c54c687e0', id, 0, 14 FROM apps WHERE id = 'org.gnome.Decibels' OR slug = 'org.gnome.Decibels' LIMIT 1;
-- Winamp
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('bc5c9a4839741b85c60c12cd3807cbe5', 'winamp', 'Winamp', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('winamp', 'bc5c9a4839741b85c60c12cd3807cbe5', 'Winamp', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'faedde0684595d31a4dc594e6122824a', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 1 FROM apps WHERE id = 'org.fooyin.fooyin' OR slug = 'org.fooyin.fooyin' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '86ad0d040296a95181a544772c256c25', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 2 FROM apps WHERE id = 'org.kde.amarok' OR slug = 'org.kde.amarok' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0b20fecca5c7bb8d4f155cf18c0aa75a', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 3 FROM apps WHERE id = 'org.atheme.audacious' OR slug = 'org.atheme.audacious' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b3f07885c9cf59e349870a7223daece0', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 4 FROM apps WHERE id = 'org.clementine_player.Clementine' OR slug = 'org.clementine_player.Clementine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7c3b7e0f6741eaab97ed29c6626f8f56', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 5 FROM apps WHERE id = 'io.bassi.Amberol' OR slug = 'io.bassi.Amberol' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0ca6c29039cd619921499d5a21f83d80', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 6 FROM apps WHERE id = 'org.gnome.Rhythmbox3' OR slug = 'org.gnome.Rhythmbox3' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ff9c9966e8cdf7ed178caca7a5876020', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 7 FROM apps WHERE id = 'com.sayonara_player.Sayonara' OR slug = 'com.sayonara_player.Sayonara' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7afcbb4f401b026b15ab165f5e36c595', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 8 FROM apps WHERE id = 'org.gnome.Lollypop' OR slug = 'org.gnome.Lollypop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '675bafa6e1be1757ef0c1b14b10836d3', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 9 FROM apps WHERE id = 'org.kde.elisa' OR slug = 'org.kde.elisa' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '25cf49a5aa04668fa67b165c783f194f', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 10 FROM apps WHERE id = 'org.gnome.Music' OR slug = 'org.gnome.Music' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '43c57a3feac8f10d677a1f0465da7a78', 'bc5c9a4839741b85c60c12cd3807cbe5', id, 0, 11 FROM apps WHERE id = 'com.github.neithern.g4music' OR slug = 'com.github.neithern.g4music' LIMIT 1;
-- foobar2000
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('037d8e30ee3ae50f7ea927c129fafcc3', 'foobar2000', 'foobar2000', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('foobar2000', '037d8e30ee3ae50f7ea927c129fafcc3', 'foobar2000', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f2bed5456956a889e084495a6b4aca8c', '037d8e30ee3ae50f7ea927c129fafcc3', id, 0, 1 FROM apps WHERE id = 'org.fooyin.fooyin' OR slug = 'org.fooyin.fooyin' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ece14fdf824e7c280bcc23071e9bcfd1', '037d8e30ee3ae50f7ea927c129fafcc3', id, 0, 2 FROM apps WHERE id = 'org.clementine_player.Clementine' OR slug = 'org.clementine_player.Clementine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bcfeb842be9d023fc21fa3f62073c3cb', '037d8e30ee3ae50f7ea927c129fafcc3', id, 0, 3 FROM apps WHERE id = 'org.kde.amarok' OR slug = 'org.kde.amarok' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '864fd7dcbb7e2ba453204e9261f69e8e', '037d8e30ee3ae50f7ea927c129fafcc3', id, 0, 4 FROM apps WHERE id = 'org.atheme.audacious' OR slug = 'org.atheme.audacious' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4e197ae800fa0c73fc50db201eae875a', '037d8e30ee3ae50f7ea927c129fafcc3', id, 0, 5 FROM apps WHERE id = 'io.github.quodlibet.QuodLibet' OR slug = 'io.github.quodlibet.QuodLibet' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2dc7184b24ffc691ca8c22895fb5e364', '037d8e30ee3ae50f7ea927c129fafcc3', id, 0, 6 FROM apps WHERE id = 'com.sayonara_player.Sayonara' OR slug = 'com.sayonara_player.Sayonara' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '070d0a88a2d3d67a69d005af692c539e', '037d8e30ee3ae50f7ea927c129fafcc3', id, 0, 7 FROM apps WHERE id = 'io.bassi.Amberol' OR slug = 'io.bassi.Amberol' LIMIT 1;
-- Spotify
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f082882f523b3edd3e42ce033755cacb', 'spotify', 'Spotify', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('spotify', 'f082882f523b3edd3e42ce033755cacb', 'Spotify', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1022f62c518aa373884b1a22287c34a5', 'f082882f523b3edd3e42ce033755cacb', id, 1, 1 FROM apps WHERE id = 'com.spotify.Client' OR slug = 'com.spotify.Client' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c3ca12790d997c689aa1aea53c18d85c', 'f082882f523b3edd3e42ce033755cacb', id, 0, 2 FROM apps WHERE id = 'org.fooyin.fooyin' OR slug = 'org.fooyin.fooyin' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '24ae679ea51126764a093ffd7f31d587', 'f082882f523b3edd3e42ce033755cacb', id, 0, 3 FROM apps WHERE id = 'org.clementine_player.Clementine' OR slug = 'org.clementine_player.Clementine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dc77764d606aa433e211cc7f1b5f3679', 'f082882f523b3edd3e42ce033755cacb', id, 0, 4 FROM apps WHERE id = 'org.kde.amarok' OR slug = 'org.kde.amarok' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b1b2f9b8681e50e017fd6734114615ef', 'f082882f523b3edd3e42ce033755cacb', id, 0, 5 FROM apps WHERE id = 'org.gnome.Lollypop' OR slug = 'org.gnome.Lollypop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7015548b8ad440c2d34a19ca2f80a89b', 'f082882f523b3edd3e42ce033755cacb', id, 0, 6 FROM apps WHERE id = 'org.gnome.Rhythmbox3' OR slug = 'org.gnome.Rhythmbox3' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6b89d4f170fe20660bc687c701056fa2', 'f082882f523b3edd3e42ce033755cacb', id, 0, 7 FROM apps WHERE id = 'dev.diegovsky.Riff' OR slug = 'dev.diegovsky.Riff' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '176e7c7372fd71957da0c278fa843b28', 'f082882f523b3edd3e42ce033755cacb', id, 0, 8 FROM apps WHERE id = 'org.js.nuclear.Nuclear' OR slug = 'org.js.nuclear.Nuclear' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bab96b98e3f9d5db76bd99c61051d1a0', 'f082882f523b3edd3e42ce033755cacb', id, 0, 9 FROM apps WHERE id = 'dev.aunetx.deezer' OR slug = 'dev.aunetx.deezer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3c99480c7a16be84b595edb9632fd59d', 'f082882f523b3edd3e42ce033755cacb', id, 0, 10 FROM apps WHERE id = 'io.bassi.Amberol' OR slug = 'io.bassi.Amberol' LIMIT 1;
-- Windows Media Player
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3e67642fc079fa271fb5d531f22e4a01', 'windows-media-player', 'Windows Media Player', 'Microsoft', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsmediaplayer', '3e67642fc079fa271fb5d531f22e4a01', 'Windows Media Player', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4cc6e746a26743f5424f1231bf371e96', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 1 FROM apps WHERE id = 'org.videolan.VLC' OR slug = 'org.videolan.VLC' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd235ae69219cd4fd8335244de54735db', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 2 FROM apps WHERE id = 'io.mpv.Mpv' OR slug = 'io.mpv.Mpv' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '15fec32acd79ca20fcfaddf976828f28', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 3 FROM apps WHERE id = 'org.gnome.Totem' OR slug = 'org.gnome.Totem' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fe17f2d2ba68cd7d433fd39c820ecea2', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 4 FROM apps WHERE id = 'info.smplayer.SMPlayer' OR slug = 'info.smplayer.SMPlayer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd51626346630538e3093662712c5cefa', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 5 FROM apps WHERE id = 'io.github.celluloid_player.Celluloid' OR slug = 'io.github.celluloid_player.Celluloid' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9e2ff71993ded41d0a638746a36a09fe', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 6 FROM apps WHERE id = 'com.github.rafostar.Clapper' OR slug = 'com.github.rafostar.Clapper' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '60d4cf5b4045dd13ed0b3f8c240a6c55', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 7 FROM apps WHERE id = 'org.kde.haruna' OR slug = 'org.kde.haruna' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c0093cfc3c3fa47903563772ff70edad', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 8 FROM apps WHERE id = 'io.github.diegopvlk.Cine' OR slug = 'io.github.diegopvlk.Cine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c2b059f7dccbc0c9cbf8a8c6a4fd56dd', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 9 FROM apps WHERE id = 'org.kde.dragonplayer' OR slug = 'org.kde.dragonplayer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a02f10da162626375660a181347ee490', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 10 FROM apps WHERE id = 'org.kde.kaffeine' OR slug = 'org.kde.kaffeine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1d769985757978443460c2ae7e1e265c', '3e67642fc079fa271fb5d531f22e4a01', id, 0, 11 FROM apps WHERE id = 'io.github.mpc_qt.mpc-qt' OR slug = 'io.github.mpc_qt.mpc-qt' LIMIT 1;
-- MusicBee
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7b72f5b224bfdbf0a661433738409835', 'musicbee', 'MusicBee', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('musicbee', '7b72f5b224bfdbf0a661433738409835', 'MusicBee', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '091fdefa88d4cf3867e42389f89358b8', '7b72f5b224bfdbf0a661433738409835', id, 0, 1 FROM apps WHERE id = 'org.gnome.Rhythmbox3' OR slug = 'org.gnome.Rhythmbox3' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cf65353938b2ef45985cd2c5ee368710', '7b72f5b224bfdbf0a661433738409835', id, 0, 2 FROM apps WHERE id = 'org.clementine_player.Clementine' OR slug = 'org.clementine_player.Clementine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5b89a0f42c7b43e87bf592abc3c46a6b', '7b72f5b224bfdbf0a661433738409835', id, 0, 3 FROM apps WHERE id = 'org.kde.amarok' OR slug = 'org.kde.amarok' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f1ec0ec2d3bfef911a941785f4f3c278', '7b72f5b224bfdbf0a661433738409835', id, 0, 4 FROM apps WHERE id = 'org.gnome.Lollypop' OR slug = 'org.gnome.Lollypop' LIMIT 1;
-- AIMP
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f9e4bd070f638ebf66ec2d06d45bb91f', 'aimp', 'AIMP', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('aimp', 'f9e4bd070f638ebf66ec2d06d45bb91f', 'AIMP', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f564c3911bdc87775b4abb606e65908a', 'f9e4bd070f638ebf66ec2d06d45bb91f', id, 0, 1 FROM apps WHERE id = 'org.fooyin.fooyin' OR slug = 'org.fooyin.fooyin' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1083135e814e561a15c57f864240c4aa', 'f9e4bd070f638ebf66ec2d06d45bb91f', id, 0, 2 FROM apps WHERE id = 'org.atheme.audacious' OR slug = 'org.atheme.audacious' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e9a2f0735fc6303f050e6a491e6977fa', 'f9e4bd070f638ebf66ec2d06d45bb91f', id, 0, 3 FROM apps WHERE id = 'io.bassi.Amberol' OR slug = 'io.bassi.Amberol' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '11723fd54be948e33c244b26bcc0dd32', 'f9e4bd070f638ebf66ec2d06d45bb91f', id, 0, 4 FROM apps WHERE id = 'org.clementine_player.Clementine' OR slug = 'org.clementine_player.Clementine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e2259a17e58d8b2b27afe6229c0d3e56', 'f9e4bd070f638ebf66ec2d06d45bb91f', id, 0, 5 FROM apps WHERE id = 'com.sayonara_player.Sayonara' OR slug = 'com.sayonara_player.Sayonara' LIMIT 1;
-- Apple Music
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c5c0b1a81a5ade62f4340e218c629e26', 'apple-music', 'Apple Music', 'Apple', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('applemusic', 'c5c0b1a81a5ade62f4340e218c629e26', 'Apple Music', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '43e3aabb44f0f05b32d430b80a83e7e3', 'c5c0b1a81a5ade62f4340e218c629e26', id, 0, 1 FROM apps WHERE id = 'org.fooyin.fooyin' OR slug = 'org.fooyin.fooyin' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '40cf90880b752168d43d1606b27050ff', 'c5c0b1a81a5ade62f4340e218c629e26', id, 0, 2 FROM apps WHERE id = 'org.kde.amarok' OR slug = 'org.kde.amarok' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2b8ad4209c4f86f5b0b5f1d1de52e048', 'c5c0b1a81a5ade62f4340e218c629e26', id, 0, 3 FROM apps WHERE id = 'org.clementine_player.Clementine' OR slug = 'org.clementine_player.Clementine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fdad6c14d130fc618a7066144a29349b', 'c5c0b1a81a5ade62f4340e218c629e26', id, 0, 4 FROM apps WHERE id = 'org.gnome.Rhythmbox3' OR slug = 'org.gnome.Rhythmbox3' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8f7028c88324d87511a4818e909da882', 'c5c0b1a81a5ade62f4340e218c629e26', id, 0, 5 FROM apps WHERE id = 'org.gnome.Lollypop' OR slug = 'org.gnome.Lollypop' LIMIT 1;
-- Deezer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d921b649fd952f00ab1895f3ec93f4fd', 'deezer', 'Deezer', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('deezer', 'd921b649fd952f00ab1895f3ec93f4fd', 'Deezer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd380c967adfd89a4f2ec550d398bb57f', 'd921b649fd952f00ab1895f3ec93f4fd', id, 0, 1 FROM apps WHERE id = 'dev.aunetx.deezer' OR slug = 'dev.aunetx.deezer' LIMIT 1;
-- YouTube Music
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('558764447f7fcaaa6ccc7e8c6c40056f', 'youtube-music', 'YouTube Music', 'Google', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('youtubemusic', '558764447f7fcaaa6ccc7e8c6c40056f', 'YouTube Music', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6942327a2db2d04cdee680d97fb032ba', '558764447f7fcaaa6ccc7e8c6c40056f', id, 0, 1 FROM apps WHERE id = 'org.kde.audiotube' OR slug = 'org.kde.audiotube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7196542c151eacf503421852a2f76029', '558764447f7fcaaa6ccc7e8c6c40056f', id, 0, 2 FROM apps WHERE id = 'jp.nonbili.noutube' OR slug = 'jp.nonbili.noutube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '901405b035c126faddb3bf8ddac5d108', '558764447f7fcaaa6ccc7e8c6c40056f', id, 0, 3 FROM apps WHERE id = 'org.js.nuclear.Nuclear' OR slug = 'org.js.nuclear.Nuclear' LIMIT 1;
-- VLC
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('51da237069d1954576edb8de1a5c600a', 'vlc', 'VLC', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('vlc', '51da237069d1954576edb8de1a5c600a', 'VLC', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('vlcmediaplayer', '51da237069d1954576edb8de1a5c600a', 'VLC media player', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '81c4821931cfe186016634f328fa8c7f', '51da237069d1954576edb8de1a5c600a', id, 1, 1 FROM apps WHERE id = 'org.videolan.VLC' OR slug = 'org.videolan.VLC' LIMIT 1;
-- KMPlayer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c759ff4119fb8a76965ea23322adafce', 'kmplayer', 'KMPlayer', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('kmplayer', 'c759ff4119fb8a76965ea23322adafce', 'KMPlayer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6094045fa06769f3378abfcc505a076f', 'c759ff4119fb8a76965ea23322adafce', id, 0, 1 FROM apps WHERE id = 'org.videolan.VLC' OR slug = 'org.videolan.VLC' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '94087b41305b9bb77f4dcef8ca83343e', 'c759ff4119fb8a76965ea23322adafce', id, 0, 2 FROM apps WHERE id = 'io.mpv.Mpv' OR slug = 'io.mpv.Mpv' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ca073f68b3b14251c4a7ca764a2af114', 'c759ff4119fb8a76965ea23322adafce', id, 0, 3 FROM apps WHERE id = 'info.smplayer.SMPlayer' OR slug = 'info.smplayer.SMPlayer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e85a7ed023097281e427598ee6350adf', 'c759ff4119fb8a76965ea23322adafce', id, 0, 4 FROM apps WHERE id = 'io.github.celluloid_player.Celluloid' OR slug = 'io.github.celluloid_player.Celluloid' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '63c14d04aa2ca416ae8f32fec8dda970', 'c759ff4119fb8a76965ea23322adafce', id, 0, 5 FROM apps WHERE id = 'com.github.rafostar.Clapper' OR slug = 'com.github.rafostar.Clapper' LIMIT 1;
-- PotPlayer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1728ced05cd52f37c26b7e432902064e', 'potplayer', 'PotPlayer', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('potplayer', '1728ced05cd52f37c26b7e432902064e', 'PotPlayer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c9a1e34ffcb6ab999867d3683f6bf27a', '1728ced05cd52f37c26b7e432902064e', id, 0, 1 FROM apps WHERE id = 'org.videolan.VLC' OR slug = 'org.videolan.VLC' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7948513c28d85c1dfd830d339361a81f', '1728ced05cd52f37c26b7e432902064e', id, 0, 2 FROM apps WHERE id = 'io.mpv.Mpv' OR slug = 'io.mpv.Mpv' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '55881e1e4ce2a5368309d1595acf7802', '1728ced05cd52f37c26b7e432902064e', id, 0, 3 FROM apps WHERE id = 'info.smplayer.SMPlayer' OR slug = 'info.smplayer.SMPlayer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9bcccd9f0be32747931189fb97d94394', '1728ced05cd52f37c26b7e432902064e', id, 0, 4 FROM apps WHERE id = 'io.github.celluloid_player.Celluloid' OR slug = 'io.github.celluloid_player.Celluloid' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0cd370692601864051f0873d5ffc54ff', '1728ced05cd52f37c26b7e432902064e', id, 0, 5 FROM apps WHERE id = 'org.kde.haruna' OR slug = 'org.kde.haruna' LIMIT 1;
-- GOM Player
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('65df9b61a6527bb569e86c836d89e63c', 'gom-player', 'GOM Player', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('gomplayer', '65df9b61a6527bb569e86c836d89e63c', 'GOM Player', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd83717d031e0f031d3bc1768653396b8', '65df9b61a6527bb569e86c836d89e63c', id, 0, 1 FROM apps WHERE id = 'org.videolan.VLC' OR slug = 'org.videolan.VLC' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3edd723d1529d7c38e84b182632cbd78', '65df9b61a6527bb569e86c836d89e63c', id, 0, 2 FROM apps WHERE id = 'io.mpv.Mpv' OR slug = 'io.mpv.Mpv' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fc599db10b3d8edbdea189bf43fb90de', '65df9b61a6527bb569e86c836d89e63c', id, 0, 3 FROM apps WHERE id = 'info.smplayer.SMPlayer' OR slug = 'info.smplayer.SMPlayer' LIMIT 1;
-- MPC-HC
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ba21441e32db5ab364b5d9d6472503c0', 'mpc-hc', 'MPC-HC', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mpchc', 'ba21441e32db5ab364b5d9d6472503c0', 'MPC-HC', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mediaplayerclassic', 'ba21441e32db5ab364b5d9d6472503c0', 'Media Player Classic', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4232f3a50153e332cd2027b857ece6eb', 'ba21441e32db5ab364b5d9d6472503c0', id, 0, 1 FROM apps WHERE id = 'io.github.mpc_qt.mpc-qt' OR slug = 'io.github.mpc_qt.mpc-qt' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b9f012a795378fc22e2de7b43de6f023', 'ba21441e32db5ab364b5d9d6472503c0', id, 0, 2 FROM apps WHERE id = 'io.mpv.Mpv' OR slug = 'io.mpv.Mpv' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2e9f554e2f3f4b7bbf782c868d8e56dd', 'ba21441e32db5ab364b5d9d6472503c0', id, 0, 3 FROM apps WHERE id = 'info.smplayer.SMPlayer' OR slug = 'info.smplayer.SMPlayer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1a647dd960d4df01ed6a38ee765e09c0', 'ba21441e32db5ab364b5d9d6472503c0', id, 0, 4 FROM apps WHERE id = 'org.videolan.VLC' OR slug = 'org.videolan.VLC' LIMIT 1;
-- K-Lite Codec Pack
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('72969f01afc463a7a0a8fd17a68489cf', 'k-lite-codec-pack', 'K-Lite Codec Pack', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('klitecodecpack', '72969f01afc463a7a0a8fd17a68489cf', 'K-Lite Codec Pack', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1b33859eb0747290a3a0f0589cc899bd', '72969f01afc463a7a0a8fd17a68489cf', id, 0, 1 FROM apps WHERE id = 'org.videolan.VLC' OR slug = 'org.videolan.VLC' LIMIT 1;
-- Sony Vegas
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a25194f770e3eba46ab8ff0a00305e1a', 'sony-vegas', 'Sony Vegas', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('sonyvegas', 'a25194f770e3eba46ab8ff0a00305e1a', 'Sony Vegas', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c07199c7b356c2de6be5b42c366b7b9f', 'a25194f770e3eba46ab8ff0a00305e1a', id, 0, 1 FROM apps WHERE id = 'org.kde.kdenlive' OR slug = 'org.kde.kdenlive' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ce1d0d2ea4de7d4ca2368430c1ca1b75', 'a25194f770e3eba46ab8ff0a00305e1a', id, 0, 2 FROM apps WHERE id = 'org.openshot.OpenShot' OR slug = 'org.openshot.OpenShot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ec601bd31a99393a18c773f68d602ccd', 'a25194f770e3eba46ab8ff0a00305e1a', id, 0, 3 FROM apps WHERE id = 'org.shotcut.Shotcut' OR slug = 'org.shotcut.Shotcut' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b2a98a960361c51759ac7f2ca1deddee', 'a25194f770e3eba46ab8ff0a00305e1a', id, 0, 4 FROM apps WHERE id = 'org.olivevideoeditor.Olive' OR slug = 'org.olivevideoeditor.Olive' LIMIT 1;
-- DaVinci Resolve
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('723e12a4809b669896be59c2c0b99ee9', 'davinci-resolve', 'DaVinci Resolve', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('davinciresolve', '723e12a4809b669896be59c2c0b99ee9', 'DaVinci Resolve', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b37c63c70873b3f8583a4d75592a7f43', '723e12a4809b669896be59c2c0b99ee9', id, 0, 1 FROM apps WHERE id = 'org.kde.kdenlive' OR slug = 'org.kde.kdenlive' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '62c5b98dc3d788567d0e96c0d3873946', '723e12a4809b669896be59c2c0b99ee9', id, 0, 2 FROM apps WHERE id = 'org.shotcut.Shotcut' OR slug = 'org.shotcut.Shotcut' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '706e8aa0bfbc97b23e2d932c5b3f9d30', '723e12a4809b669896be59c2c0b99ee9', id, 0, 3 FROM apps WHERE id = 'org.olivevideoeditor.Olive' OR slug = 'org.olivevideoeditor.Olive' LIMIT 1;
-- Final Cut Pro
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('73f4009abf03505960091916bcf61d07', 'final-cut-pro', 'Final Cut Pro', 'Apple', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('finalcutpro', '73f4009abf03505960091916bcf61d07', 'Final Cut Pro', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '91db739b63fcedd58cfa3e0f66ce453c', '73f4009abf03505960091916bcf61d07', id, 0, 1 FROM apps WHERE id = 'org.kde.kdenlive' OR slug = 'org.kde.kdenlive' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1e8638af6369669bb3caefc173aa5bbf', '73f4009abf03505960091916bcf61d07', id, 0, 2 FROM apps WHERE id = 'org.shotcut.Shotcut' OR slug = 'org.shotcut.Shotcut' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '54838b7b7d2fb053311322857591a766', '73f4009abf03505960091916bcf61d07', id, 0, 3 FROM apps WHERE id = 'org.olivevideoeditor.Olive' OR slug = 'org.olivevideoeditor.Olive' LIMIT 1;
-- iMovie
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7ffa3eddae22ab158644880ff91dc206', 'imovie', 'iMovie', 'Apple', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('imovie', '7ffa3eddae22ab158644880ff91dc206', 'iMovie', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2d905b875805b66bcedc4e573a7875f6', '7ffa3eddae22ab158644880ff91dc206', id, 0, 1 FROM apps WHERE id = 'org.kde.kdenlive' OR slug = 'org.kde.kdenlive' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fcd92f0feba52d242e87e0f5dfa58c96', '7ffa3eddae22ab158644880ff91dc206', id, 0, 2 FROM apps WHERE id = 'org.openshot.OpenShot' OR slug = 'org.openshot.OpenShot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7fcebd081f36e5ac563199a9b1b9c4c1', '7ffa3eddae22ab158644880ff91dc206', id, 0, 3 FROM apps WHERE id = 'org.pitivi.Pitivi' OR slug = 'org.pitivi.Pitivi' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '49b2b4e4a6a6d0f0abfa6a3b242fb297', '7ffa3eddae22ab158644880ff91dc206', id, 0, 4 FROM apps WHERE id = 'io.github.jliljebl.Flowblade' OR slug = 'io.github.jliljebl.Flowblade' LIMIT 1;
-- Windows Movie Maker
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a84c0952fbeb13dfc9933d8359661f7f', 'windows-movie-maker', 'Windows Movie Maker', 'Microsoft', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsmoviemaker', 'a84c0952fbeb13dfc9933d8359661f7f', 'Windows Movie Maker', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5db77fd1954147943b7b793c6cc914ec', 'a84c0952fbeb13dfc9933d8359661f7f', id, 0, 1 FROM apps WHERE id = 'org.openshot.OpenShot' OR slug = 'org.openshot.OpenShot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a253fa006ddbcef99ecd1a577869a9e8', 'a84c0952fbeb13dfc9933d8359661f7f', id, 0, 2 FROM apps WHERE id = 'org.pitivi.Pitivi' OR slug = 'org.pitivi.Pitivi' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1ea5928ec8e9a6f7586c38b2a0193751', 'a84c0952fbeb13dfc9933d8359661f7f', id, 0, 3 FROM apps WHERE id = 'io.github.jliljebl.Flowblade' OR slug = 'io.github.jliljebl.Flowblade' LIMIT 1;
-- Camtasia
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('37c6c1bc0ee29e9c48ca709d91cf430e', 'camtasia', 'Camtasia', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('camtasia', '37c6c1bc0ee29e9c48ca709d91cf430e', 'Camtasia', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2ca67a9d7a5fe18b66e51a4fecdf1b81', '37c6c1bc0ee29e9c48ca709d91cf430e', id, 0, 1 FROM apps WHERE id = 'com.obsproject.Studio' OR slug = 'com.obsproject.Studio' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2f7f1ea586138e611160a2e7948b2097', '37c6c1bc0ee29e9c48ca709d91cf430e', id, 0, 2 FROM apps WHERE id = 'org.kde.kdenlive' OR slug = 'org.kde.kdenlive' LIMIT 1;
-- OBS Studio
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('fa796e79925aeabe3764ef0c2da86268', 'obs-studio', 'OBS Studio', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('obsstudio', 'fa796e79925aeabe3764ef0c2da86268', 'OBS Studio', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '56405752250d27ceb17074fc1a3ce4b8', 'fa796e79925aeabe3764ef0c2da86268', id, 1, 1 FROM apps WHERE id = 'com.obsproject.Studio' OR slug = 'com.obsproject.Studio' LIMIT 1;
-- Bandicam
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3e8fe292a6f2ab80128b914a22f6266f', 'bandicam', 'Bandicam', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('bandicam', '3e8fe292a6f2ab80128b914a22f6266f', 'Bandicam', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c0b0772935486899eeda5095ac5b3f1e', '3e8fe292a6f2ab80128b914a22f6266f', id, 0, 1 FROM apps WHERE id = 'com.obsproject.Studio' OR slug = 'com.obsproject.Studio' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c654fa07c3398b8424da50cc519a045d', '3e8fe292a6f2ab80128b914a22f6266f', id, 0, 2 FROM apps WHERE id = 'com.dec05eba.gpu_screen_recorder' OR slug = 'com.dec05eba.gpu_screen_recorder' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '470a4ddec6563e76d18b6ee0ae950156', '3e8fe292a6f2ab80128b914a22f6266f', id, 0, 3 FROM apps WHERE id = 'sa.sy.bluerecorder' OR slug = 'sa.sy.bluerecorder' LIMIT 1;
-- Fraps
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('91f5c257b3c57a4252fd0069252abd1d', 'fraps', 'Fraps', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('fraps', '91f5c257b3c57a4252fd0069252abd1d', 'Fraps', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8b14d2a16005ccc00bc193cc0762d478', '91f5c257b3c57a4252fd0069252abd1d', id, 0, 1 FROM apps WHERE id = 'com.obsproject.Studio' OR slug = 'com.obsproject.Studio' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e778ee3f7cfd96a506f0ccec6a2b3043', '91f5c257b3c57a4252fd0069252abd1d', id, 0, 2 FROM apps WHERE id = 'com.dec05eba.gpu_screen_recorder' OR slug = 'com.dec05eba.gpu_screen_recorder' LIMIT 1;
-- XSplit
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7b37b7ca56625fabe201d1e3972921e9', 'xsplit', 'XSplit', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('xsplit', '7b37b7ca56625fabe201d1e3972921e9', 'XSplit', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '09211b19ac0ad1a219f229daca2cff4e', '7b37b7ca56625fabe201d1e3972921e9', id, 0, 1 FROM apps WHERE id = 'com.obsproject.Studio' OR slug = 'com.obsproject.Studio' LIMIT 1;
-- Streamlabs
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1526af2e55fc8c9447c94e1676730db3', 'streamlabs', 'Streamlabs', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('streamlabs', '1526af2e55fc8c9447c94e1676730db3', 'Streamlabs', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0f0258024e7c9ee078fc971d2f085849', '1526af2e55fc8c9447c94e1676730db3', id, 0, 1 FROM apps WHERE id = 'com.obsproject.Studio' OR slug = 'com.obsproject.Studio' LIMIT 1;
-- Nvidia Shadowplay
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d0164a21e1ef8b2868fb6c7d99138d11', 'nvidia-shadowplay', 'Nvidia Shadowplay', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('nvidiashadowplay', 'd0164a21e1ef8b2868fb6c7d99138d11', 'Nvidia Shadowplay', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '094236ddde0d07a00bbbfcaa8d0fe435', 'd0164a21e1ef8b2868fb6c7d99138d11', id, 0, 1 FROM apps WHERE id = 'com.dec05eba.gpu_screen_recorder' OR slug = 'com.dec05eba.gpu_screen_recorder' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '45a5582e551a88a20f147f63c0b1e4ab', 'd0164a21e1ef8b2868fb6c7d99138d11', id, 0, 2 FROM apps WHERE id = 'com.obsproject.Studio' OR slug = 'com.obsproject.Studio' LIMIT 1;
-- Audacity
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a1aa64c0e460b5a19b89fce4727622b9', 'audacity', 'Audacity', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('audacity', 'a1aa64c0e460b5a19b89fce4727622b9', 'Audacity', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9af7488df2979c0a2a866a3570d1aab2', 'a1aa64c0e460b5a19b89fce4727622b9', id, 1, 1 FROM apps WHERE id = 'org.audacityteam.Audacity' OR slug = 'org.audacityteam.Audacity' LIMIT 1;
-- Adobe Audition
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('0b920de940b8418120c7bd1009eb8d44', 'adobe-audition', 'Adobe Audition', 'Adobe', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobeaudition', '0b920de940b8418120c7bd1009eb8d44', 'Adobe Audition', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '00295c568bb97e905bc9cf803b6721df', '0b920de940b8418120c7bd1009eb8d44', id, 0, 1 FROM apps WHERE id = 'org.audacityteam.Audacity' OR slug = 'org.audacityteam.Audacity' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fcd3ec37f06ee29e9c7555d22049f41e', '0b920de940b8418120c7bd1009eb8d44', id, 0, 2 FROM apps WHERE id = 'org.ardour.Ardour' OR slug = 'org.ardour.Ardour' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1316e52828ee0443ace1893f844390b6', '0b920de940b8418120c7bd1009eb8d44', id, 0, 3 FROM apps WHERE id = 'fm.reaper.Reaper' OR slug = 'fm.reaper.Reaper' LIMIT 1;
-- FL Studio
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2b4283671cff0e00f18598b1c3e29fec', 'fl-studio', 'FL Studio', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('flstudio', '2b4283671cff0e00f18598b1c3e29fec', 'FL Studio', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ce2accfedef97278ffccea7f14a8624c', '2b4283671cff0e00f18598b1c3e29fec', id, 0, 1 FROM apps WHERE id = 'org.ardour.Ardour' OR slug = 'org.ardour.Ardour' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5fbaa091e7cc3e9d96a4f219f5b5019a', '2b4283671cff0e00f18598b1c3e29fec', id, 0, 2 FROM apps WHERE id = 'org.zrythm.Zrythm' OR slug = 'org.zrythm.Zrythm' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '26ef727be8953eadce4f899180a2b598', '2b4283671cff0e00f18598b1c3e29fec', id, 0, 3 FROM apps WHERE id = 'io.lmms.LMMS' OR slug = 'io.lmms.LMMS' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9694d090d3eda0e5fca8e63b13a87c4d', '2b4283671cff0e00f18598b1c3e29fec', id, 0, 4 FROM apps WHERE id = 'fm.reaper.Reaper' OR slug = 'fm.reaper.Reaper' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ce0fae3b2f93dde3b612bf2c171b2e62', '2b4283671cff0e00f18598b1c3e29fec', id, 0, 5 FROM apps WHERE id = 'com.bitwig.BitwigStudio' OR slug = 'com.bitwig.BitwigStudio' LIMIT 1;
-- Ableton Live
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a4905e9090c0553cb904447b03d1f42b', 'ableton-live', 'Ableton Live', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('abletonlive', 'a4905e9090c0553cb904447b03d1f42b', 'Ableton Live', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '85806797f4e4db32514314fea68e1e86', 'a4905e9090c0553cb904447b03d1f42b', id, 0, 1 FROM apps WHERE id = 'org.ardour.Ardour' OR slug = 'org.ardour.Ardour' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fcb28d9b7fdc57ae26ef30f53289248d', 'a4905e9090c0553cb904447b03d1f42b', id, 0, 2 FROM apps WHERE id = 'org.zrythm.Zrythm' OR slug = 'org.zrythm.Zrythm' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '289b88a5f54f17b583e23f0afa725077', 'a4905e9090c0553cb904447b03d1f42b', id, 0, 3 FROM apps WHERE id = 'com.bitwig.BitwigStudio' OR slug = 'com.bitwig.BitwigStudio' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '250ef08185dadfaa8dcb8c2ec4017de2', 'a4905e9090c0553cb904447b03d1f42b', id, 0, 4 FROM apps WHERE id = 'fm.reaper.Reaper' OR slug = 'fm.reaper.Reaper' LIMIT 1;
-- Logic Pro
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ed11c03e05538fb72d3a8ba2392e576e', 'logic-pro', 'Logic Pro', 'Apple', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('logicpro', 'ed11c03e05538fb72d3a8ba2392e576e', 'Logic Pro', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dd1be04efb507bc91524cc3d1b4ae729', 'ed11c03e05538fb72d3a8ba2392e576e', id, 0, 1 FROM apps WHERE id = 'org.ardour.Ardour' OR slug = 'org.ardour.Ardour' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4e753196e7231e279d4735b0b3205234', 'ed11c03e05538fb72d3a8ba2392e576e', id, 0, 2 FROM apps WHERE id = 'org.zrythm.Zrythm' OR slug = 'org.zrythm.Zrythm' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '440bb50fdf2ca702a50602e416e01832', 'ed11c03e05538fb72d3a8ba2392e576e', id, 0, 3 FROM apps WHERE id = 'io.lmms.LMMS' OR slug = 'io.lmms.LMMS' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cec75a8a2f9d2a6f22322b9f9d531f64', 'ed11c03e05538fb72d3a8ba2392e576e', id, 0, 4 FROM apps WHERE id = 'fm.reaper.Reaper' OR slug = 'fm.reaper.Reaper' LIMIT 1;
-- GarageBand
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3ad2c0af214a14a0f7ca0617069b4a19', 'garageband', 'GarageBand', 'Apple', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('garageband', '3ad2c0af214a14a0f7ca0617069b4a19', 'GarageBand', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '27cb9f397dd7ab49d4f86cc861d878aa', '3ad2c0af214a14a0f7ca0617069b4a19', id, 0, 1 FROM apps WHERE id = 'io.lmms.LMMS' OR slug = 'io.lmms.LMMS' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '00b1765d1ab0e0f9e8e6723d95da4e22', '3ad2c0af214a14a0f7ca0617069b4a19', id, 0, 2 FROM apps WHERE id = 'org.ardour.Ardour' OR slug = 'org.ardour.Ardour' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e464bdd291eec4a64e19c00870a406e8', '3ad2c0af214a14a0f7ca0617069b4a19', id, 0, 3 FROM apps WHERE id = 'org.zrythm.Zrythm' OR slug = 'org.zrythm.Zrythm' LIMIT 1;
-- Cubase
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('61aa100af9816c58b01b131aeeb1bbaa', 'cubase', 'Cubase', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cubase', '61aa100af9816c58b01b131aeeb1bbaa', 'Cubase', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'be9df58d43247e24404df31476958c89', '61aa100af9816c58b01b131aeeb1bbaa', id, 0, 1 FROM apps WHERE id = 'org.ardour.Ardour' OR slug = 'org.ardour.Ardour' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '81418862dfe298ac179d5d12ee08ebcd', '61aa100af9816c58b01b131aeeb1bbaa', id, 0, 2 FROM apps WHERE id = 'org.zrythm.Zrythm' OR slug = 'org.zrythm.Zrythm' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cfd7db96f6afccf7a20c2d9380c0f57b', '61aa100af9816c58b01b131aeeb1bbaa', id, 0, 3 FROM apps WHERE id = 'fm.reaper.Reaper' OR slug = 'fm.reaper.Reaper' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '65ee8af3d5622b197b127cc6a8d223ec', '61aa100af9816c58b01b131aeeb1bbaa', id, 0, 4 FROM apps WHERE id = 'com.bitwig.BitwigStudio' OR slug = 'com.bitwig.BitwigStudio' LIMIT 1;
-- Pro Tools
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ee51acddbb218f839edbb058df1c3cbb', 'pro-tools', 'Pro Tools', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('protools', 'ee51acddbb218f839edbb058df1c3cbb', 'Pro Tools', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b1957da6fba865881d2eb3a9e87a194a', 'ee51acddbb218f839edbb058df1c3cbb', id, 0, 1 FROM apps WHERE id = 'org.ardour.Ardour' OR slug = 'org.ardour.Ardour' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7b7decba493169467d147a4ae57d150c', 'ee51acddbb218f839edbb058df1c3cbb', id, 0, 2 FROM apps WHERE id = 'fm.reaper.Reaper' OR slug = 'fm.reaper.Reaper' LIMIT 1;
-- Reaper
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b72617bcbe7b2b4fb8be138c686396ff', 'reaper', 'Reaper', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('reaper', 'b72617bcbe7b2b4fb8be138c686396ff', 'Reaper', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7c03486b44e91b5acf45b9fbd3beee88', 'b72617bcbe7b2b4fb8be138c686396ff', id, 1, 1 FROM apps WHERE id = 'fm.reaper.Reaper' OR slug = 'fm.reaper.Reaper' LIMIT 1;
-- Traktor
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('67a67eeebe1ecbdf412b84a3115ab85e', 'traktor', 'Traktor', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('traktor', '67a67eeebe1ecbdf412b84a3115ab85e', 'Traktor', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '37a0ecde086fa14fb7d0d7e6b00d5319', '67a67eeebe1ecbdf412b84a3115ab85e', id, 0, 1 FROM apps WHERE id = 'org.mixxx.Mixxx' OR slug = 'org.mixxx.Mixxx' LIMIT 1;
-- Serato DJ
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b1536b2c9dd66fcee35a14415db1edf5', 'serato-dj', 'Serato DJ', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('seratodj', 'b1536b2c9dd66fcee35a14415db1edf5', 'Serato DJ', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e96df102ac041ddd68791403543bd800', 'b1536b2c9dd66fcee35a14415db1edf5', id, 0, 1 FROM apps WHERE id = 'org.mixxx.Mixxx' OR slug = 'org.mixxx.Mixxx' LIMIT 1;
-- Virtual DJ
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a76a432e9b8bf2ec34f642654d1c2194', 'virtual-dj', 'Virtual DJ', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('virtualdj', 'a76a432e9b8bf2ec34f642654d1c2194', 'Virtual DJ', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '68ad979bf2d866380fdd30c0a0d15f24', 'a76a432e9b8bf2ec34f642654d1c2194', id, 0, 1 FROM apps WHERE id = 'org.mixxx.Mixxx' OR slug = 'org.mixxx.Mixxx' LIMIT 1;
-- Sibelius
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5ab5ec10e9e5db92fefdb9a6f1445547', 'sibelius', 'Sibelius', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('sibelius', '5ab5ec10e9e5db92fefdb9a6f1445547', 'Sibelius', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8aa942e706e22bb64ddd11a5c65ae4fd', '5ab5ec10e9e5db92fefdb9a6f1445547', id, 0, 1 FROM apps WHERE id = 'org.musescore.MuseScore' OR slug = 'org.musescore.MuseScore' LIMIT 1;
-- Finale
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('634b79b66cfd743f7463b03d1adbc2cf', 'finale', 'Finale', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('finale', '634b79b66cfd743f7463b03d1adbc2cf', 'Finale', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8a05034adbcd873f98cbefb45a492d2e', '634b79b66cfd743f7463b03d1adbc2cf', id, 0, 1 FROM apps WHERE id = 'org.musescore.MuseScore' OR slug = 'org.musescore.MuseScore' LIMIT 1;
-- HandBrake
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d58ef5ac3aa84e8b0e50a71ba147e48e', 'handbrake', 'HandBrake', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('handbrake', 'd58ef5ac3aa84e8b0e50a71ba147e48e', 'HandBrake', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '32e1b974fe3b931de4c961e847fd450b', 'd58ef5ac3aa84e8b0e50a71ba147e48e', id, 1, 1 FROM apps WHERE id = 'fr.handbrake.ghb' OR slug = 'fr.handbrake.ghb' LIMIT 1;
-- Format Factory
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d3af504215b0ebc27cd0d022dae7b84b', 'format-factory', 'Format Factory', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('formatfactory', 'd3af504215b0ebc27cd0d022dae7b84b', 'Format Factory', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '099761383a6a99a36c84645861f03106', 'd3af504215b0ebc27cd0d022dae7b84b', id, 0, 1 FROM apps WHERE id = 'fr.handbrake.ghb' OR slug = 'fr.handbrake.ghb' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '52b9e1ceeaeda5278ee5b73948ad8407', 'd3af504215b0ebc27cd0d022dae7b84b', id, 0, 2 FROM apps WHERE id = 'com.github.robertsanseries.ciano' OR slug = 'com.github.robertsanseries.ciano' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd11a0b74a183010f101a9dc1d70efceb', 'd3af504215b0ebc27cd0d022dae7b84b', id, 0, 3 FROM apps WHERE id = 'page.codeberg.tahoso.azul-box' OR slug = 'page.codeberg.tahoso.azul-box' LIMIT 1;
-- Any Video Converter
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9100a364f3638426fc859ff49e25eba7', 'any-video-converter', 'Any Video Converter', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('anyvideoconverter', '9100a364f3638426fc859ff49e25eba7', 'Any Video Converter', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c20c538de42b94ca433bd007c0c6be9f', '9100a364f3638426fc859ff49e25eba7', id, 0, 1 FROM apps WHERE id = 'fr.handbrake.ghb' OR slug = 'fr.handbrake.ghb' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '068d11855e8e1c2f8acb977047df7b41', '9100a364f3638426fc859ff49e25eba7', id, 0, 2 FROM apps WHERE id = 'com.github.robertsanseries.ciano' OR slug = 'com.github.robertsanseries.ciano' LIMIT 1;
-- MakeMKV
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('43af2fa38c1f3c913c5bd813b928198e', 'makemkv', 'MakeMKV', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('makemkv', '43af2fa38c1f3c913c5bd813b928198e', 'MakeMKV', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f80bbe38bd803061704add9c4af822a1', '43af2fa38c1f3c913c5bd813b928198e', id, 1, 1 FROM apps WHERE id = 'com.makemkv.MakeMKV' OR slug = 'com.makemkv.MakeMKV' LIMIT 1;
-- LosslessCut
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8be002ba1e7f4817d591be8c7e14fa9a', 'losslesscut', 'LosslessCut', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('losslesscut', '8be002ba1e7f4817d591be8c7e14fa9a', 'LosslessCut', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9aaeb582ea581ad3f4ec528eb3595eb0', '8be002ba1e7f4817d591be8c7e14fa9a', id, 1, 1 FROM apps WHERE id = 'no.mifi.losslesscut' OR slug = 'no.mifi.losslesscut' LIMIT 1;
-- MKVToolNix
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8f1750069ebff6475e569fa91a6b7639', 'mkvtoolnix', 'MKVToolNix', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mkvtoolnix', '8f1750069ebff6475e569fa91a6b7639', 'MKVToolNix', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f820393ef9d6b6b6f69e0d5e6eaeaffb', '8f1750069ebff6475e569fa91a6b7639', id, 1, 1 FROM apps WHERE id = 'org.bunkus.mkvtoolnix-gui' OR slug = 'org.bunkus.mkvtoolnix-gui' LIMIT 1;
-- Plex
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b75e450a25e8045c4d76e045c2e9274a', 'plex', 'Plex', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('plex', 'b75e450a25e8045c4d76e045c2e9274a', 'Plex', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '31bd2e5bb6be42ddbb5b7f9e1e6109f0', 'b75e450a25e8045c4d76e045c2e9274a', id, 1, 1 FROM apps WHERE id = 'tv.plex.PlexDesktop' OR slug = 'tv.plex.PlexDesktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '53c955f01a0e8aa39b7987925bb784d9', 'b75e450a25e8045c4d76e045c2e9274a', id, 0, 2 FROM apps WHERE id = 'tv.plex.PlexHTPC' OR slug = 'tv.plex.PlexHTPC' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '57e59aabcbe65c9fb57d318ce670d057', 'b75e450a25e8045c4d76e045c2e9274a', id, 0, 3 FROM apps WHERE id = 'com.plexamp.Plexamp' OR slug = 'com.plexamp.Plexamp' LIMIT 1;
-- Kodi
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('98547212bac9ce9fecbb345f20959777', 'kodi', 'Kodi', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('kodi', '98547212bac9ce9fecbb345f20959777', 'Kodi', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '82ac2e0979c568f9ccdd63a5a86d2882', '98547212bac9ce9fecbb345f20959777', id, 1, 1 FROM apps WHERE id = 'tv.kodi.Kodi' OR slug = 'tv.kodi.Kodi' LIMIT 1;
-- Jellyfin
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('27cbbd55d46aaf2be625cf4aa9e4c39a', 'jellyfin', 'Jellyfin', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('jellyfin', '27cbbd55d46aaf2be625cf4aa9e4c39a', 'Jellyfin', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '568abfff9f6058b6091cd0845153ae4f', '27cbbd55d46aaf2be625cf4aa9e4c39a', id, 1, 1 FROM apps WHERE id = 'org.jellyfin.JellyfinDesktop' OR slug = 'org.jellyfin.JellyfinDesktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2e842a789631a510713061dca2d0cea7', '27cbbd55d46aaf2be625cf4aa9e4c39a', id, 0, 2 FROM apps WHERE id = 'com.github.iwalton3.jellyfin-media-player' OR slug = 'com.github.iwalton3.jellyfin-media-player' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6ab13a9ea9fe6cd4a72d49a24b30a377', '27cbbd55d46aaf2be625cf4aa9e4c39a', id, 1, 3 FROM apps WHERE id = 'org.jellyfin.JellyfinServer' OR slug = 'org.jellyfin.JellyfinServer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '018281b03778f7c12e5984b47beea551', '27cbbd55d46aaf2be625cf4aa9e4c39a', id, 0, 4 FROM apps WHERE id = 'cafe.avery.Delfin' OR slug = 'cafe.avery.Delfin' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2c0ea44092fe445f6e7ec063fb70bfaa', '27cbbd55d46aaf2be625cf4aa9e4c39a', id, 0, 5 FROM apps WHERE id = 'com.unicornsonlsd.finamp' OR slug = 'com.unicornsonlsd.finamp' LIMIT 1;
-- Emby
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e7c98902f62f13a438a4cab783d8b74c', 'emby', 'Emby', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('emby', 'e7c98902f62f13a438a4cab783d8b74c', 'Emby', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd8205ce6f9096fbd438b82ee891d0389', 'e7c98902f62f13a438a4cab783d8b74c', id, 0, 1 FROM apps WHERE id = 'org.jellyfin.JellyfinDesktop' OR slug = 'org.jellyfin.JellyfinDesktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fba1861ecec01228185babebb1f5abd7', 'e7c98902f62f13a438a4cab783d8b74c', id, 0, 2 FROM apps WHERE id = 'org.jellyfin.JellyfinServer' OR slug = 'org.jellyfin.JellyfinServer' LIMIT 1;
-- Apple Podcasts
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('58d1c51b5cd585636910305648fa7340', 'apple-podcasts', 'Apple Podcasts', 'Apple', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('applepodcasts', '58d1c51b5cd585636910305648fa7340', 'Apple Podcasts', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6cb1af28837c2f787abf783de55233f4', '58d1c51b5cd585636910305648fa7340', id, 0, 1 FROM apps WHERE id = 'org.gnome.Podcasts' OR slug = 'org.gnome.Podcasts' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1f0f30e8d65dedddd467fbf321c9748c', '58d1c51b5cd585636910305648fa7340', id, 0, 2 FROM apps WHERE id = 'org.kde.kasts' OR slug = 'org.kde.kasts' LIMIT 1;
-- Pocket Casts
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8effa11d1ace8f03f0081ff891f18cf6', 'pocket-casts', 'Pocket Casts', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('pocketcasts', '8effa11d1ace8f03f0081ff891f18cf6', 'Pocket Casts', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c127b8410f7c70d6503e719b45b47b4f', '8effa11d1ace8f03f0081ff891f18cf6', id, 0, 1 FROM apps WHERE id = 'org.gnome.Podcasts' OR slug = 'org.gnome.Podcasts' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '16e1f3b8995e72f848756536b81b8114', '8effa11d1ace8f03f0081ff891f18cf6', id, 0, 2 FROM apps WHERE id = 'org.kde.kasts' OR slug = 'org.kde.kasts' LIMIT 1;
-- TuneIn
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3b6dfd03e414b2993e46be04ba8f2326', 'tunein', 'TuneIn', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('tunein', '3b6dfd03e414b2993e46be04ba8f2326', 'TuneIn', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'eede27d5b92aefec7bbd789b78ce559c', '3b6dfd03e414b2993e46be04ba8f2326', id, 0, 1 FROM apps WHERE id = 'de.haeckerfelix.Shortwave' OR slug = 'de.haeckerfelix.Shortwave' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '33a59f2ce6368583e6db3fb7e97e1a5f', '3b6dfd03e414b2993e46be04ba8f2326', id, 0, 2 FROM apps WHERE id = 'io.gitlab.Goodvibes' OR slug = 'io.gitlab.Goodvibes' LIMIT 1;
-- Audible
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('0f04d664cc22bf90bd162ce4afb187cc', 'audible', 'Audible', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('audible', '0f04d664cc22bf90bd162ce4afb187cc', 'Audible', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0370128839666bc864c973f4d4044dc9', '0f04d664cc22bf90bd162ce4afb187cc', id, 0, 1 FROM apps WHERE id = 'com.github.geigi.cozy' OR slug = 'com.github.geigi.cozy' LIMIT 1;
-- Shazam
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d1f10ac9079d687eaf5298c07d683b07', 'shazam', 'Shazam', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('shazam', 'd1f10ac9079d687eaf5298c07d683b07', 'Shazam', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '345c6da4afba3b965fdaefdb6b330403', 'd1f10ac9079d687eaf5298c07d683b07', id, 0, 1 FROM apps WHERE id = 'io.github.seadve.Mousai' OR slug = 'io.github.seadve.Mousai' LIMIT 1;
-- SoundHound
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('49f912c459cb1243beedce82aa8f8295', 'soundhound', 'SoundHound', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('soundhound', '49f912c459cb1243beedce82aa8f8295', 'SoundHound', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'aafd5e61a4fe8f465f3ba092b0d7d888', '49f912c459cb1243beedce82aa8f8295', id, 0, 1 FROM apps WHERE id = 'io.github.seadve.Mousai' OR slug = 'io.github.seadve.Mousai' LIMIT 1;
-- Nero
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ecbe5b737645b173778371e262d6520a', 'nero', 'Nero', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('nero', 'ecbe5b737645b173778371e262d6520a', 'Nero', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a1660ee9fab00ab336a324bc6e4dd0db', 'ecbe5b737645b173778371e262d6520a', id, 0, 1 FROM apps WHERE id = 'org.gnome.Brasero' OR slug = 'org.gnome.Brasero' LIMIT 1;
-- ImgBurn
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('188fc6a5f7262b0e53723d2c9ae78c8c', 'imgburn', 'ImgBurn', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('imgburn', '188fc6a5f7262b0e53723d2c9ae78c8c', 'ImgBurn', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4bc757b926e61812c1fe5373495317ed', '188fc6a5f7262b0e53723d2c9ae78c8c', id, 0, 1 FROM apps WHERE id = 'org.gnome.Brasero' OR slug = 'org.gnome.Brasero' LIMIT 1;
-- CDex
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3754480b356477c587bdb6a213ccd529', 'cdex', 'CDex', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cdex', '3754480b356477c587bdb6a213ccd529', 'CDex', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3c21c09eff332c6bcc03b4ec0b5b87ca', '3754480b356477c587bdb6a213ccd529', id, 0, 1 FROM apps WHERE id = 'ca.littlesvr.asunder' OR slug = 'ca.littlesvr.asunder' LIMIT 1;
-- EAC
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1454b794a3fa7f7b25f19454c4e037b5', 'eac', 'EAC', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('eac', '1454b794a3fa7f7b25f19454c4e037b5', 'EAC', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b5d8ad917bc466c1a63596563a96561c', '1454b794a3fa7f7b25f19454c4e037b5', id, 0, 1 FROM apps WHERE id = 'ca.littlesvr.asunder' OR slug = 'ca.littlesvr.asunder' LIMIT 1;
-- Mp3tag
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b87b8533c729c034e6072baefd393d2f', 'mp3tag', 'Mp3tag', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mp3tag', 'b87b8533c729c034e6072baefd393d2f', 'Mp3tag', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ea9d933960c584e99ceeafbd699733cf', 'b87b8533c729c034e6072baefd393d2f', id, 0, 1 FROM apps WHERE id = 'org.musicbrainz.Picard' OR slug = 'org.musicbrainz.Picard' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '992637e4b39e9f479da7e8247cd3850a', 'b87b8533c729c034e6072baefd393d2f', id, 0, 2 FROM apps WHERE id = 'app.drey.EarTag' OR slug = 'app.drey.EarTag' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '679c6af1093c20571f27ceb8220a7598', 'b87b8533c729c034e6072baefd393d2f', id, 0, 3 FROM apps WHERE id = 'org.gnome.EasyTAG' OR slug = 'org.gnome.EasyTAG' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '81d63f0c296e456774b83535fa095697', 'b87b8533c729c034e6072baefd393d2f', id, 0, 4 FROM apps WHERE id = 'org.kde.kid3' OR slug = 'org.kde.kid3' LIMIT 1;
-- Zoom
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('df45bf3ba2845d59d907a482875afb29', 'zoom', 'Zoom', 'Zoom Communications', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('zoom', 'df45bf3ba2845d59d907a482875afb29', 'Zoom', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('zoomworkplace', 'df45bf3ba2845d59d907a482875afb29', 'Zoom Workplace', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('zoommeetings', 'df45bf3ba2845d59d907a482875afb29', 'Zoom Meetings', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '795b4db9b41596deace436e22f1933ea', 'df45bf3ba2845d59d907a482875afb29', id, 1, 1 FROM apps WHERE id = 'us.zoom.Zoom' OR slug = 'us.zoom.Zoom' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6bbbd92ba17be96fe63c7220441a3484', 'df45bf3ba2845d59d907a482875afb29', id, 0, 2 FROM apps WHERE id = 'org.jitsi.jitsi-meet' OR slug = 'org.jitsi.jitsi-meet' LIMIT 1;
-- Google Meet
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('700626a0f342acfb5b472077d8c03f3e', 'google-meet', 'Google Meet', 'Google', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('googlemeet', '700626a0f342acfb5b472077d8c03f3e', 'Google Meet', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4ba8cc73f9f90a1cf78e6e86ef13e167', '700626a0f342acfb5b472077d8c03f3e', id, 0, 1 FROM apps WHERE id = 'org.jitsi.jitsi-meet' OR slug = 'org.jitsi.jitsi-meet' LIMIT 1;
-- Windows Camera
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7962ec5ee6fc55045068135759c4cb88', 'windows-camera', 'Windows Camera', 'Microsoft', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowscamera', '7962ec5ee6fc55045068135759c4cb88', 'Windows Camera', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2d34d32cb2883bdb2beda0b9834fe56c', '7962ec5ee6fc55045068135759c4cb88', id, 0, 1 FROM apps WHERE id = 'org.gnome.Snapshot' OR slug = 'org.gnome.Snapshot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '66dbe645b31569c3042f6ce9b563738f', '7962ec5ee6fc55045068135759c4cb88', id, 0, 2 FROM apps WHERE id = 'io.github.cosmic_utils.camera' OR slug = 'io.github.cosmic_utils.camera' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2b764dbfbe5936fc20fa5a5dbe166e35', '7962ec5ee6fc55045068135759c4cb88', id, 0, 3 FROM apps WHERE id = 'org.kde.kamoso' OR slug = 'org.kde.kamoso' LIMIT 1;
-- YouTube
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('53bc8f6c9da1b23e2485bc9c8452cc7e', 'youtube', 'YouTube', 'Google', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('youtube', '53bc8f6c9da1b23e2485bc9c8452cc7e', 'YouTube', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('youtubedesktop', '53bc8f6c9da1b23e2485bc9c8452cc7e', 'YouTube Desktop', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a58b60a57acd648632a57b0d32e3a840', '53bc8f6c9da1b23e2485bc9c8452cc7e', id, 0, 1 FROM apps WHERE id = 'io.freetubeapp.FreeTube' OR slug = 'io.freetubeapp.FreeTube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c0583708d72fffb68d615f0b48ff51a7', '53bc8f6c9da1b23e2485bc9c8452cc7e', id, 0, 2 FROM apps WHERE id = 'org.kde.plasmatube' OR slug = 'org.kde.plasmatube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fe96c8de9bea9e8d331f43b13d5ae58a', '53bc8f6c9da1b23e2485bc9c8452cc7e', id, 0, 3 FROM apps WHERE id = 'us.materialio.Materialious' OR slug = 'us.materialio.Materialious' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '70ae6b5ca61122e28061fdeb7985ca63', '53bc8f6c9da1b23e2485bc9c8452cc7e', id, 0, 4 FROM apps WHERE id = 'jp.nonbili.noutube' OR slug = 'jp.nonbili.noutube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e3dc59c7595ecdfeb66a0fafbbfc7bce', '53bc8f6c9da1b23e2485bc9c8452cc7e', id, 0, 5 FROM apps WHERE id = 'app.grayjay.Grayjay' OR slug = 'app.grayjay.Grayjay' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '274e7ef711688d7af99b7b134221684b', '53bc8f6c9da1b23e2485bc9c8452cc7e', id, 0, 6 FROM apps WHERE id = 'de.schmidhuberj.tubefeeder' OR slug = 'de.schmidhuberj.tubefeeder' LIMIT 1;
-- Otter.ai
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4814d6f32282d40aa76129be15027e56', 'otter-ai', 'Otter.ai', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('otterai', '4814d6f32282d40aa76129be15027e56', 'Otter.ai', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '62935b57f2277cff79dd830455de9318', '4814d6f32282d40aa76129be15027e56', id, 0, 1 FROM apps WHERE id = 'io.github.chidiwilliams.Buzz' OR slug = 'io.github.chidiwilliams.Buzz' LIMIT 1;
-- IPTV Player
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('daa254123515e79e0913dd621febf9a4', 'iptv-player', 'IPTV Player', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('iptvplayer', 'daa254123515e79e0913dd621febf9a4', 'IPTV Player', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1b5ffcc21979e7b3e2de28ca00f409e7', 'daa254123515e79e0913dd621febf9a4', id, 0, 1 FROM apps WHERE id = 'io.github.falldaemon.engplayer' OR slug = 'io.github.falldaemon.engplayer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd3e3ef90f2fe5f2eb442c69802c2ef87', 'daa254123515e79e0913dd621febf9a4', id, 0, 2 FROM apps WHERE id = 'dev.fredol.open-tv' OR slug = 'dev.fredol.open-tv' LIMIT 1;
-- Equalizer APO
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('cf24c7138b0f7c89a2f09840637b22ec', 'equalizer-apo', 'Equalizer APO', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('equalizerapo', 'cf24c7138b0f7c89a2f09840637b22ec', 'Equalizer APO', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '97f3b212461ddbe84e3a23d096f71dea', 'cf24c7138b0f7c89a2f09840637b22ec', id, 0, 1 FROM apps WHERE id = 'com.github.wwmm.easyeffects' OR slug = 'com.github.wwmm.easyeffects' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a986207eec85ae7a8c430b8b3e845585', 'cf24c7138b0f7c89a2f09840637b22ec', id, 0, 2 FROM apps WHERE id = 'com.github.wwmm.pulseeffects' OR slug = 'com.github.wwmm.pulseeffects' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '319be79145d62ba0689ed8dea481653e', 'cf24c7138b0f7c89a2f09840637b22ec', id, 0, 3 FROM apps WHERE id = 'me.timschneeberger.jdsp4linux' OR slug = 'me.timschneeberger.jdsp4linux' LIMIT 1;
-- Voicemeeter
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c8b0076e848711bbfb8fcea5ddcc2e9c', 'voicemeeter', 'Voicemeeter', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('voicemeeter', 'c8b0076e848711bbfb8fcea5ddcc2e9c', 'Voicemeeter', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '132029a207b7f3ab49a6a1597543eaab', 'c8b0076e848711bbfb8fcea5ddcc2e9c', id, 0, 1 FROM apps WHERE id = 'com.github.wwmm.easyeffects' OR slug = 'com.github.wwmm.easyeffects' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5bc204dfe2301dd7b5caaddb0b4ade1d', 'c8b0076e848711bbfb8fcea5ddcc2e9c', id, 0, 2 FROM apps WHERE id = 'org.pipewire.Helvum' OR slug = 'org.pipewire.Helvum' LIMIT 1;
-- Noisli
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6650444088f24fd606e44ad1c103d76c', 'noisli', 'Noisli', NULL, (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('noisli', '6650444088f24fd606e44ad1c103d76c', 'Noisli', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a28d5a420a15b8579ee76e732c35649f', '6650444088f24fd606e44ad1c103d76c', id, 0, 1 FROM apps WHERE id = 'com.rafaelmardojai.Blanket' OR slug = 'com.rafaelmardojai.Blanket' LIMIT 1;
-- Adobe Photoshop
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e143e32afa60afe46cf448e127d05f60', 'adobe-photoshop', 'Adobe Photoshop', 'Adobe', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobephotoshop', 'e143e32afa60afe46cf448e127d05f60', 'Adobe Photoshop', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('photoshop', 'e143e32afa60afe46cf448e127d05f60', 'Photoshop', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4c2dea143ef859ad7bd4e56422f38d57', 'e143e32afa60afe46cf448e127d05f60', id, 0, 1 FROM apps WHERE id = 'org.gimp.GIMP' OR slug = 'org.gimp.GIMP' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8cc3430b44b8cb2c9280b7bbceace187', 'e143e32afa60afe46cf448e127d05f60', id, 0, 2 FROM apps WHERE id = 'org.kde.krita' OR slug = 'org.kde.krita' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c7c3b75a32c760d3e4b11110233a002d', 'e143e32afa60afe46cf448e127d05f60', id, 0, 3 FROM apps WHERE id = 'com.github.PintaProject.Pinta' OR slug = 'com.github.PintaProject.Pinta' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b385d42f93e41289b8776d52cc2b9807', 'e143e32afa60afe46cf448e127d05f60', id, 0, 4 FROM apps WHERE id = 'org.mypaint.MyPaint' OR slug = 'org.mypaint.MyPaint' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7c38eb0a49403072ad22c9b347960904', 'e143e32afa60afe46cf448e127d05f60', id, 0, 5 FROM apps WHERE id = 'io.photoflare.photoflare' OR slug = 'io.photoflare.photoflare' LIMIT 1;
-- Paint.NET
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('26117ae89e7b6ac36b33b56d13018ff7', 'paint-net', 'Paint.NET', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('paintnet', '26117ae89e7b6ac36b33b56d13018ff7', 'Paint.NET', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6f50152696aa4bc7e93f882e16af3173', '26117ae89e7b6ac36b33b56d13018ff7', id, 0, 1 FROM apps WHERE id = 'com.github.PintaProject.Pinta' OR slug = 'com.github.PintaProject.Pinta' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '82daa32536727ed1a9ec61efc174bd5b', '26117ae89e7b6ac36b33b56d13018ff7', id, 0, 2 FROM apps WHERE id = 'org.gimp.GIMP' OR slug = 'org.gimp.GIMP' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '967c18ef4622a3a55acf60bc9cdab524', '26117ae89e7b6ac36b33b56d13018ff7', id, 0, 3 FROM apps WHERE id = 'io.photoflare.photoflare' OR slug = 'io.photoflare.photoflare' LIMIT 1;
-- GIMP
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4fd32bc82e96ae8a0319ff3f1aa8f344', 'gimp', 'GIMP', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('gimp', '4fd32bc82e96ae8a0319ff3f1aa8f344', 'GIMP', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a73b2da6f0a65492375afa0e6ffe1fcb', '4fd32bc82e96ae8a0319ff3f1aa8f344', id, 1, 1 FROM apps WHERE id = 'org.gimp.GIMP' OR slug = 'org.gimp.GIMP' LIMIT 1;
-- Krita
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c3055bbce9fc22cd2a23fca1656d12a2', 'krita', 'Krita', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('krita', 'c3055bbce9fc22cd2a23fca1656d12a2', 'Krita', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b115441f1f6ce1a3664b87533216470d', 'c3055bbce9fc22cd2a23fca1656d12a2', id, 1, 1 FROM apps WHERE id = 'org.kde.krita' OR slug = 'org.kde.krita' LIMIT 1;
-- Adobe Lightroom
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9bee69ce630abc5725d74128a552d526', 'adobe-lightroom', 'Adobe Lightroom', 'Adobe', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobelightroom', '9bee69ce630abc5725d74128a552d526', 'Adobe Lightroom', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('lightroom', '9bee69ce630abc5725d74128a552d526', 'Lightroom', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '83a1858666f31ca808bd62b5c15b139f', '9bee69ce630abc5725d74128a552d526', id, 0, 1 FROM apps WHERE id = 'org.darktable.Darktable' OR slug = 'org.darktable.Darktable' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cf78f24c32a8333b744b6939652cedbb', '9bee69ce630abc5725d74128a552d526', id, 0, 2 FROM apps WHERE id = 'com.rawtherapee.RawTherapee' OR slug = 'com.rawtherapee.RawTherapee' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0bfa7d2b55076fcd8e06bf0317089660', '9bee69ce630abc5725d74128a552d526', id, 0, 3 FROM apps WHERE id = 'io.github.CyberTimon.RapidRAW' OR slug = 'io.github.CyberTimon.RapidRAW' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'adcfd1bf386db6590d80f926b1a44e95', '9bee69ce630abc5725d74128a552d526', id, 0, 4 FROM apps WHERE id = 'org.gnome.Shotwell' OR slug = 'org.gnome.Shotwell' LIMIT 1;
-- Capture One
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e8fef7367091ed07d63f5cb24255011c', 'capture-one', 'Capture One', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('captureone', 'e8fef7367091ed07d63f5cb24255011c', 'Capture One', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c66e72f33e623a44f9a5221692fc8df2', 'e8fef7367091ed07d63f5cb24255011c', id, 0, 1 FROM apps WHERE id = 'org.darktable.Darktable' OR slug = 'org.darktable.Darktable' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b3ea29cc38418fbff92e9ad2e1dc7364', 'e8fef7367091ed07d63f5cb24255011c', id, 0, 2 FROM apps WHERE id = 'com.rawtherapee.RawTherapee' OR slug = 'com.rawtherapee.RawTherapee' LIMIT 1;
-- Adobe Illustrator
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7d7b05ae237f49209ae1a0948088177a', 'adobe-illustrator', 'Adobe Illustrator', 'Adobe', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobeillustrator', '7d7b05ae237f49209ae1a0948088177a', 'Adobe Illustrator', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('illustrator', '7d7b05ae237f49209ae1a0948088177a', 'Illustrator', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '06031b2be79fafb980ebefe6d56deef9', '7d7b05ae237f49209ae1a0948088177a', id, 0, 1 FROM apps WHERE id = 'org.inkscape.Inkscape' OR slug = 'org.inkscape.Inkscape' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5f488458cc2f8929266dc5221912e8cb', '7d7b05ae237f49209ae1a0948088177a', id, 0, 2 FROM apps WHERE id = 'com.boxy_svg.BoxySVG' OR slug = 'com.boxy_svg.BoxySVG' LIMIT 1;
-- CorelDRAW
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6809dba28529a9152950ba0e268e9f28', 'coreldraw', 'CorelDRAW', 'Corel', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('coreldraw', '6809dba28529a9152950ba0e268e9f28', 'CorelDRAW', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5e4ef174dfa90b7615c51a8abf57c8b1', '6809dba28529a9152950ba0e268e9f28', id, 0, 1 FROM apps WHERE id = 'org.inkscape.Inkscape' OR slug = 'org.inkscape.Inkscape' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c3a375c4391a9e50d1874cce91ec9d35', '6809dba28529a9152950ba0e268e9f28', id, 0, 2 FROM apps WHERE id = 'com.boxy_svg.BoxySVG' OR slug = 'com.boxy_svg.BoxySVG' LIMIT 1;
-- Figma
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3691c4edbea9012471871b712ef47846', 'figma', 'Figma', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('figma', '3691c4edbea9012471871b712ef47846', 'Figma', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a430532069d91c080d5022511f1396e5', '3691c4edbea9012471871b712ef47846', id, 0, 1 FROM apps WHERE id = 'com.icons8.Lunacy' OR slug = 'com.icons8.Lunacy' LIMIT 1;
-- Sketch
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2660bee1c19275efd3ea4df294b85f07', 'sketch', 'Sketch', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('sketch', '2660bee1c19275efd3ea4df294b85f07', 'Sketch', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ee18aed871e28c4bfb04d461ad6cea18', '2660bee1c19275efd3ea4df294b85f07', id, 0, 1 FROM apps WHERE id = 'com.icons8.Lunacy' OR slug = 'com.icons8.Lunacy' LIMIT 1;
-- Canva
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9c73c6c566b68d37a0a601f38530dbcb', 'canva', 'Canva', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('canva', '9c73c6c566b68d37a0a601f38530dbcb', 'Canva', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8002d1604b85ceda9ff5a59a77374916', '9c73c6c566b68d37a0a601f38530dbcb', id, 0, 1 FROM apps WHERE id = 'com.icons8.Lunacy' OR slug = 'com.icons8.Lunacy' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e651a0e59d50efba545d20da1c5bd983', '9c73c6c566b68d37a0a601f38530dbcb', id, 0, 2 FROM apps WHERE id = 'org.inkscape.Inkscape' OR slug = 'org.inkscape.Inkscape' LIMIT 1;
-- Adobe InDesign
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6625912d7a6253464e358f4d4529d7f7', 'adobe-indesign', 'Adobe InDesign', 'Adobe', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobeindesign', '6625912d7a6253464e358f4d4529d7f7', 'Adobe InDesign', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('indesign', '6625912d7a6253464e358f4d4529d7f7', 'InDesign', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2aa66bc21b81b4afdaedcd2a3c4089fa', '6625912d7a6253464e358f4d4529d7f7', id, 0, 1 FROM apps WHERE id = 'net.scribus.Scribus' OR slug = 'net.scribus.Scribus' LIMIT 1;
-- Publisher
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('85c54f9e567a81e8eee0289f8fc1f53b', 'publisher', 'Publisher', 'Microsoft', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('publisher', '85c54f9e567a81e8eee0289f8fc1f53b', 'Publisher', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f9563474386b79ccccd5d88c5fbddea3', '85c54f9e567a81e8eee0289f8fc1f53b', id, 0, 1 FROM apps WHERE id = 'net.scribus.Scribus' OR slug = 'net.scribus.Scribus' LIMIT 1;
-- ACDSee
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('21b0cb545fae9d48dd8804e9b64b19bd', 'acdsee', 'ACDSee', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('acdsee', '21b0cb545fae9d48dd8804e9b64b19bd', 'ACDSee', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3d65f8180bfbf36edc03bc918db17234', '21b0cb545fae9d48dd8804e9b64b19bd', id, 0, 1 FROM apps WHERE id = 'org.gnome.eog' OR slug = 'org.gnome.eog' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '629c8d60b3534543f7f6fe85711205c2', '21b0cb545fae9d48dd8804e9b64b19bd', id, 0, 2 FROM apps WHERE id = 'org.kde.gwenview' OR slug = 'org.kde.gwenview' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cfc89c543e597b56f0a67927be3ff126', '21b0cb545fae9d48dd8804e9b64b19bd', id, 0, 3 FROM apps WHERE id = 'com.interversehq.qView' OR slug = 'com.interversehq.qView' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'db7a6adb31fd045768b447f544d41005', '21b0cb545fae9d48dd8804e9b64b19bd', id, 0, 4 FROM apps WHERE id = 'org.nomacs.ImageLounge' OR slug = 'org.nomacs.ImageLounge' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fdeae00c1d179ceb96471a75bd8a976b', '21b0cb545fae9d48dd8804e9b64b19bd', id, 0, 5 FROM apps WHERE id = 'com.xnview.XnViewMP' OR slug = 'com.xnview.XnViewMP' LIMIT 1;
-- IrfanView
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1d9e55b5dd52162ef06c782b823904e9', 'irfanview', 'IrfanView', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('irfanview', '1d9e55b5dd52162ef06c782b823904e9', 'IrfanView', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd22da793562ed923becc31007a648fa2', '1d9e55b5dd52162ef06c782b823904e9', id, 0, 1 FROM apps WHERE id = 'org.gnome.eog' OR slug = 'org.gnome.eog' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9485c74e7d0fc98578477415d805e7f7', '1d9e55b5dd52162ef06c782b823904e9', id, 0, 2 FROM apps WHERE id = 'org.kde.gwenview' OR slug = 'org.kde.gwenview' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '04df5adcf1e66070da7f7681cbd98d0d', '1d9e55b5dd52162ef06c782b823904e9', id, 0, 3 FROM apps WHERE id = 'com.interversehq.qView' OR slug = 'com.interversehq.qView' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ef3926cf0034d1f27de844b539cf37c6', '1d9e55b5dd52162ef06c782b823904e9', id, 0, 4 FROM apps WHERE id = 'org.nomacs.ImageLounge' OR slug = 'org.nomacs.ImageLounge' LIMIT 1;
-- XnView
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('cbff3a400e5cf4a7374521da97d38c98', 'xnview', 'XnView', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('xnview', 'cbff3a400e5cf4a7374521da97d38c98', 'XnView', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e1d7e5023724b34b60e4f62560b0ca55', 'cbff3a400e5cf4a7374521da97d38c98', id, 1, 1 FROM apps WHERE id = 'com.xnview.XnViewMP' OR slug = 'com.xnview.XnViewMP' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '06b753d310b31d22e05a0723d66ecd23', 'cbff3a400e5cf4a7374521da97d38c98', id, 0, 2 FROM apps WHERE id = 'com.xnview.XnConvert' OR slug = 'com.xnview.XnConvert' LIMIT 1;
-- FastStone Image Viewer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('51d94b1db6a63b450cd9c9f2d4fbeb6e', 'faststone-image-viewer', 'FastStone Image Viewer', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('faststoneimageviewer', '51d94b1db6a63b450cd9c9f2d4fbeb6e', 'FastStone Image Viewer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a66e68616f644f97706896647ab9c65c', '51d94b1db6a63b450cd9c9f2d4fbeb6e', id, 0, 1 FROM apps WHERE id = 'org.kde.gwenview' OR slug = 'org.kde.gwenview' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '873066a5fc90b504fbc59d6bc73444ad', '51d94b1db6a63b450cd9c9f2d4fbeb6e', id, 0, 2 FROM apps WHERE id = 'org.gnome.eog' OR slug = 'org.gnome.eog' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7740c05a61794a9618238a512807e621', '51d94b1db6a63b450cd9c9f2d4fbeb6e', id, 0, 3 FROM apps WHERE id = 'org.nomacs.ImageLounge' OR slug = 'org.nomacs.ImageLounge' LIMIT 1;
-- Windows Photo Viewer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('96eccde900fbbceabb6221aa9eb96239', 'windows-photo-viewer', 'Windows Photo Viewer', 'Microsoft', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsphotoviewer', '96eccde900fbbceabb6221aa9eb96239', 'Windows Photo Viewer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '28214dfeda73cd1f58ad2621cc014051', '96eccde900fbbceabb6221aa9eb96239', id, 0, 1 FROM apps WHERE id = 'org.gnome.eog' OR slug = 'org.gnome.eog' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '556cd803407d8b09667e8f7659c75dc8', '96eccde900fbbceabb6221aa9eb96239', id, 0, 2 FROM apps WHERE id = 'org.kde.gwenview' OR slug = 'org.kde.gwenview' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ea1d62d97d8d423bda177bf2239e4b27', '96eccde900fbbceabb6221aa9eb96239', id, 0, 3 FROM apps WHERE id = 'com.interversehq.qView' OR slug = 'com.interversehq.qView' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd55b33294c387d63d23c34c405a3a141', '96eccde900fbbceabb6221aa9eb96239', id, 0, 4 FROM apps WHERE id = 'org.gnome.Shotwell' OR slug = 'org.gnome.Shotwell' LIMIT 1;
-- Picasa
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ee63912bdbda6d3c8513387e16299605', 'picasa', 'Picasa', 'Google', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('picasa', 'ee63912bdbda6d3c8513387e16299605', 'Picasa', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0066f243e555ef14211afaaf548d1e7d', 'ee63912bdbda6d3c8513387e16299605', id, 0, 1 FROM apps WHERE id = 'org.gnome.Shotwell' OR slug = 'org.gnome.Shotwell' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6f9b45585bd3e470172f952d5ae6ac76', 'ee63912bdbda6d3c8513387e16299605', id, 0, 2 FROM apps WHERE id = 'org.kde.digikam' OR slug = 'org.kde.digikam' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '00cc0d647a7651b1625eb34210005831', 'ee63912bdbda6d3c8513387e16299605', id, 0, 3 FROM apps WHERE id = 'app.fotema.Fotema' OR slug = 'app.fotema.Fotema' LIMIT 1;
-- Google Photos
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('dbf762f63f7afe12355b33fb9f873004', 'google-photos', 'Google Photos', 'Google', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('googlephotos', 'dbf762f63f7afe12355b33fb9f873004', 'Google Photos', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '50050be2c4dd9d1926f6bc9f0bb976d3', 'dbf762f63f7afe12355b33fb9f873004', id, 0, 1 FROM apps WHERE id = 'org.gnome.Shotwell' OR slug = 'org.gnome.Shotwell' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8029312967b794fcb43c0775c64421c0', 'dbf762f63f7afe12355b33fb9f873004', id, 0, 2 FROM apps WHERE id = 'org.kde.digikam' OR slug = 'org.kde.digikam' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '334c0aac3e51e5e1ea3c568ca12724e9', 'dbf762f63f7afe12355b33fb9f873004', id, 0, 3 FROM apps WHERE id = 'app.fotema.Fotema' OR slug = 'app.fotema.Fotema' LIMIT 1;
-- Apple Photos
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5b0262a3d03873a9810b9f13cadc2f52', 'apple-photos', 'Apple Photos', 'Apple', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('applephotos', '5b0262a3d03873a9810b9f13cadc2f52', 'Apple Photos', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3370d58e05192f6daf13ff5b54675e4f', '5b0262a3d03873a9810b9f13cadc2f52', id, 0, 1 FROM apps WHERE id = 'org.gnome.Shotwell' OR slug = 'org.gnome.Shotwell' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5170bb9153c7f795cc612fb85bbcd72c', '5b0262a3d03873a9810b9f13cadc2f52', id, 0, 2 FROM apps WHERE id = 'org.kde.digikam' OR slug = 'org.kde.digikam' LIMIT 1;
-- 3ds Max
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('85b4c450274e37c4c2d4f93ee572a161', '3ds-max', '3ds Max', 'Autodesk', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('3dsmax', '85b4c450274e37c4c2d4f93ee572a161', '3ds Max', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '89d7218f8aa2413655c6855cd7f2b637', '85b4c450274e37c4c2d4f93ee572a161', id, 0, 1 FROM apps WHERE id = 'org.blender.Blender' OR slug = 'org.blender.Blender' LIMIT 1;
-- Maya
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d402568489744fb5a1becd83a9fbf224', 'maya', 'Maya', 'Autodesk', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('maya', 'd402568489744fb5a1becd83a9fbf224', 'Maya', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b40e501d82e84a269fcc67d7e2dd2669', 'd402568489744fb5a1becd83a9fbf224', id, 0, 1 FROM apps WHERE id = 'org.blender.Blender' OR slug = 'org.blender.Blender' LIMIT 1;
-- Cinema 4D
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3e86665d3c3e4ae32c414c49f5ae3704', 'cinema-4d', 'Cinema 4D', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cinema4d', '3e86665d3c3e4ae32c414c49f5ae3704', 'Cinema 4D', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e54be1ca910df4ce602360d823a1e59c', '3e86665d3c3e4ae32c414c49f5ae3704', id, 0, 1 FROM apps WHERE id = 'org.blender.Blender' OR slug = 'org.blender.Blender' LIMIT 1;
-- SketchUp
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b4062fd17b2eeceb82038ebfc18bf16f', 'sketchup', 'SketchUp', 'Trimble', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('sketchup', 'b4062fd17b2eeceb82038ebfc18bf16f', 'SketchUp', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4558da07bab89afcbed5cc4980b0ca9a', 'b4062fd17b2eeceb82038ebfc18bf16f', id, 0, 1 FROM apps WHERE id = 'org.blender.Blender' OR slug = 'org.blender.Blender' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2236ebd1070577f426c16a69c221d03d', 'b4062fd17b2eeceb82038ebfc18bf16f', id, 0, 2 FROM apps WHERE id = 'org.freecad.FreeCAD' OR slug = 'org.freecad.FreeCAD' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fe063ae523b78dc4915f7d0ba1248161', 'b4062fd17b2eeceb82038ebfc18bf16f', id, 0, 3 FROM apps WHERE id = 'com.sweethome3d.Sweethome3d' OR slug = 'com.sweethome3d.Sweethome3d' LIMIT 1;
-- Blender
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4e7f334a35ef23d1c3d1b7b6424f5cab', 'blender', 'Blender', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('blender', '4e7f334a35ef23d1c3d1b7b6424f5cab', 'Blender', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '099145c9fcaa54fa2a540950f3270fdf', '4e7f334a35ef23d1c3d1b7b6424f5cab', id, 1, 1 FROM apps WHERE id = 'org.blender.Blender' OR slug = 'org.blender.Blender' LIMIT 1;
-- AutoCAD
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('53caf64cc0ea9879bf4b562d1a206f73', 'autocad', 'AutoCAD', 'Autodesk', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('autocad', '53caf64cc0ea9879bf4b562d1a206f73', 'AutoCAD', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('autodeskautocad', '53caf64cc0ea9879bf4b562d1a206f73', 'Autodesk AutoCAD', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ccc3ead3755f7a7ce51860e52fef6f0e', '53caf64cc0ea9879bf4b562d1a206f73', id, 0, 1 FROM apps WHERE id = 'org.freecad.FreeCAD' OR slug = 'org.freecad.FreeCAD' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1ff56f40930c9aa8737c56a5e25662f8', '53caf64cc0ea9879bf4b562d1a206f73', id, 0, 2 FROM apps WHERE id = 'org.librecad.librecad' OR slug = 'org.librecad.librecad' LIMIT 1;
-- SolidWorks
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ec3e33387f3b4256baea0ffdcdde131b', 'solidworks', 'SolidWorks', 'Dassault Systèmes', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('solidworks', 'ec3e33387f3b4256baea0ffdcdde131b', 'SolidWorks', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '816873d3389b00a2e9b5d04bbcaa6a23', 'ec3e33387f3b4256baea0ffdcdde131b', id, 0, 1 FROM apps WHERE id = 'org.freecad.FreeCAD' OR slug = 'org.freecad.FreeCAD' LIMIT 1;
-- Fusion 360
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3b7efe360aa71dcba4cd35d53a591b7f', 'fusion-360', 'Fusion 360', 'Autodesk', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('fusion360', '3b7efe360aa71dcba4cd35d53a591b7f', 'Fusion 360', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '98bac5ff782e162db88fba32038d639d', '3b7efe360aa71dcba4cd35d53a591b7f', id, 0, 1 FROM apps WHERE id = 'org.freecad.FreeCAD' OR slug = 'org.freecad.FreeCAD' LIMIT 1;
-- Sweet Home 3D
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('fc239008adf89658bbe329315eccdb41', 'sweet-home-3d', 'Sweet Home 3D', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('sweethome3d', 'fc239008adf89658bbe329315eccdb41', 'Sweet Home 3D', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '96840debc9a98616c5cf0cd7668426fa', 'fc239008adf89658bbe329315eccdb41', id, 1, 1 FROM apps WHERE id = 'com.sweethome3d.Sweethome3d' OR slug = 'com.sweethome3d.Sweethome3d' LIMIT 1;
-- Adobe After Effects
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('47824580acefbd7373f0233c578edd5c', 'adobe-after-effects', 'Adobe After Effects', 'Adobe', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobeaftereffects', '47824580acefbd7373f0233c578edd5c', 'Adobe After Effects', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('aftereffects', '47824580acefbd7373f0233c578edd5c', 'After Effects', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ac7bf9873d473eea8eab161bfaa3937c', '47824580acefbd7373f0233c578edd5c', id, 0, 1 FROM apps WHERE id = 'fr.natron.Natron' OR slug = 'fr.natron.Natron' LIMIT 1;
-- Toon Boom
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('84bbc967e2c4d69dbff8d3941492806f', 'toon-boom', 'Toon Boom', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('toonboom', '84bbc967e2c4d69dbff8d3941492806f', 'Toon Boom', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9388d9de4b4ed8f2195e7572e054f9c1', '84bbc967e2c4d69dbff8d3941492806f', id, 0, 1 FROM apps WHERE id = 'io.github.OpenToonz' OR slug = 'io.github.OpenToonz' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '889c736c63c582187e25d876cd49fe51', '84bbc967e2c4d69dbff8d3941492806f', id, 0, 2 FROM apps WHERE id = 'org.pencil2d.Pencil2D' OR slug = 'org.pencil2d.Pencil2D' LIMIT 1;
-- Flash Animation
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ac1d4abf84f0a9b1e81b21e8e0d6f40a', 'flash-animation', 'Flash Animation', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('flashanimation', 'ac1d4abf84f0a9b1e81b21e8e0d6f40a', 'Flash Animation', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b700a7cc4fa819ead3f144d8329fb848', 'ac1d4abf84f0a9b1e81b21e8e0d6f40a', id, 0, 1 FROM apps WHERE id = 'io.github.OpenToonz' OR slug = 'io.github.OpenToonz' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '10c55942b8dc81a1afac288de2bc0492', 'ac1d4abf84f0a9b1e81b21e8e0d6f40a', id, 0, 2 FROM apps WHERE id = 'org.pencil2d.Pencil2D' OR slug = 'org.pencil2d.Pencil2D' LIMIT 1;
-- Snagit
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f2d388e864361b6230da05a59efb12fb', 'snagit', 'Snagit', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('snagit', 'f2d388e864361b6230da05a59efb12fb', 'Snagit', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '94b69dd8d39069cba7dae7bb8bbbae28', 'f2d388e864361b6230da05a59efb12fb', id, 0, 1 FROM apps WHERE id = 'org.flameshot.Flameshot' OR slug = 'org.flameshot.Flameshot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9fb26cd9873f8968f79b4742469a0959', 'f2d388e864361b6230da05a59efb12fb', id, 0, 2 FROM apps WHERE id = 'org.adishatz.Screenshot' OR slug = 'org.adishatz.Screenshot' LIMIT 1;
-- Snipping Tool
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6a95f47a21a4ca3c2455bc6cae3aaae4', 'snipping-tool', 'Snipping Tool', 'Microsoft', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('snippingtool', '6a95f47a21a4ca3c2455bc6cae3aaae4', 'Snipping Tool', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '844bb1bf8bd70186d0d295eb6592e75e', '6a95f47a21a4ca3c2455bc6cae3aaae4', id, 0, 1 FROM apps WHERE id = 'org.flameshot.Flameshot' OR slug = 'org.flameshot.Flameshot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '816be281c7b677d3025c77137b74b511', '6a95f47a21a4ca3c2455bc6cae3aaae4', id, 0, 2 FROM apps WHERE id = 'org.ksnip.ksnip' OR slug = 'org.ksnip.ksnip' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f3a7cca61e72eac8e9d46f5bcfb21ef6', '6a95f47a21a4ca3c2455bc6cae3aaae4', id, 0, 3 FROM apps WHERE id = 'org.adishatz.Screenshot' OR slug = 'org.adishatz.Screenshot' LIMIT 1;
-- ShareX
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b14efc8c72f7f0bc8bd5dc0669820184', 'sharex', 'ShareX', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('sharex', 'b14efc8c72f7f0bc8bd5dc0669820184', 'ShareX', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '267d7d2d932912004cba5befb52668fa', 'b14efc8c72f7f0bc8bd5dc0669820184', id, 0, 1 FROM apps WHERE id = 'org.flameshot.Flameshot' OR slug = 'org.flameshot.Flameshot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9deabd5b29cfc840068eb119d899b53d', 'b14efc8c72f7f0bc8bd5dc0669820184', id, 0, 2 FROM apps WHERE id = 'org.ksnip.ksnip' OR slug = 'org.ksnip.ksnip' LIMIT 1;
-- Greenshot
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('cfa2fa6375e219749ed30046b7a071ba', 'greenshot', 'Greenshot', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('greenshot', 'cfa2fa6375e219749ed30046b7a071ba', 'Greenshot', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9722e34e1902c2161d77485d467282a9', 'cfa2fa6375e219749ed30046b7a071ba', id, 0, 1 FROM apps WHERE id = 'org.flameshot.Flameshot' OR slug = 'org.flameshot.Flameshot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3c6cd067abd2bee3193d9f1cb173d603', 'cfa2fa6375e219749ed30046b7a071ba', id, 0, 2 FROM apps WHERE id = 'org.ksnip.ksnip' OR slug = 'org.ksnip.ksnip' LIMIT 1;
-- Adobe Scan
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ea4d22269188e00767dda1a3b2707f71', 'adobe-scan', 'Adobe Scan', 'Adobe', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobescan', 'ea4d22269188e00767dda1a3b2707f71', 'Adobe Scan', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '971f67f3e36b9b5f1c5ac121c6605a50', 'ea4d22269188e00767dda1a3b2707f71', id, 0, 1 FROM apps WHERE id = 'org.gnome.SimpleScan' OR slug = 'org.gnome.SimpleScan' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2f911507e4f25a6f7226e5e217b79d37', 'ea4d22269188e00767dda1a3b2707f71', id, 0, 2 FROM apps WHERE id = 'org.kde.skanlite' OR slug = 'org.kde.skanlite' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'eb08037f00301142e22be6b4cdcea9c8', 'ea4d22269188e00767dda1a3b2707f71', id, 0, 3 FROM apps WHERE id = 'org.kde.skanpage' OR slug = 'org.kde.skanpage' LIMIT 1;
-- ABBYY FineReader
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8c5ec068649f536cbe66b8a20f714ae3', 'abbyy-finereader', 'ABBYY FineReader', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('abbyyfinereader', '8c5ec068649f536cbe66b8a20f714ae3', 'ABBYY FineReader', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9fd5e29c303f2ed6d05c8291f912acc3', '8c5ec068649f536cbe66b8a20f714ae3', id, 0, 1 FROM apps WHERE id = 'org.gnome.OCRFeeder' OR slug = 'org.gnome.OCRFeeder' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ecc87ffd1fcfbeb31ad65082a6a8a247', '8c5ec068649f536cbe66b8a20f714ae3', id, 0, 2 FROM apps WHERE id = 'com.github.tenderowl.frog' OR slug = 'com.github.tenderowl.frog' LIMIT 1;
-- Cura
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1f0039cb295c9e4a7f938ea46678b95e', 'cura', 'Cura', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cura', '1f0039cb295c9e4a7f938ea46678b95e', 'Cura', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1c4814e7bd586eb84ef09ad753ece786', '1f0039cb295c9e4a7f938ea46678b95e', id, 1, 1 FROM apps WHERE id = 'com.ultimaker.cura' OR slug = 'com.ultimaker.cura' LIMIT 1;
-- PrusaSlicer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e096e44971a13790880d6880cbb98aa2', 'prusaslicer', 'PrusaSlicer', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('prusaslicer', 'e096e44971a13790880d6880cbb98aa2', 'PrusaSlicer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b5532cbc7da68c89a6b8fb4e75405699', 'e096e44971a13790880d6880cbb98aa2', id, 1, 1 FROM apps WHERE id = 'com.prusa3d.PrusaSlicer' OR slug = 'com.prusa3d.PrusaSlicer' LIMIT 1;
-- BambuStudio
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9108d0689a3fe7cd33bb40e3b061e1c2', 'bambustudio', 'BambuStudio', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('bambustudio', '9108d0689a3fe7cd33bb40e3b061e1c2', 'BambuStudio', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a34216296862811fee2ca4b087ad35d9', '9108d0689a3fe7cd33bb40e3b061e1c2', id, 1, 1 FROM apps WHERE id = 'com.bambulab.BambuStudio' OR slug = 'com.bambulab.BambuStudio' LIMIT 1;
-- TinyPNG
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('bf805992fcf244b1d42acbd4e35ab1f2', 'tinypng', 'TinyPNG', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('tinypng', 'bf805992fcf244b1d42acbd4e35ab1f2', 'TinyPNG', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ffb299bfdfccca32b74a5b0bb7e7b96c', 'bf805992fcf244b1d42acbd4e35ab1f2', id, 0, 1 FROM apps WHERE id = 'com.github.huluti.Curtail' OR slug = 'com.github.huluti.Curtail' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ddebc8e4914874215b9454702566eba5', 'bf805992fcf244b1d42acbd4e35ab1f2', id, 0, 2 FROM apps WHERE id = 'com.xnview.XnConvert' OR slug = 'com.xnview.XnConvert' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8a784448e5b060e575e9354774f4ae56', 'bf805992fcf244b1d42acbd4e35ab1f2', id, 0, 3 FROM apps WHERE id = 'net.fasterland.converseen' OR slug = 'net.fasterland.converseen' LIMIT 1;
-- ImageOptim
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f604f7eec4ccbf1cdccc8ddbc8167e16', 'imageoptim', 'ImageOptim', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('imageoptim', 'f604f7eec4ccbf1cdccc8ddbc8167e16', 'ImageOptim', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1be5a7a572b8b10eaeb9f92933116278', 'f604f7eec4ccbf1cdccc8ddbc8167e16', id, 0, 1 FROM apps WHERE id = 'com.github.huluti.Curtail' OR slug = 'com.github.huluti.Curtail' LIMIT 1;
-- Aseprite
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('bebad9bcda8e35cdae6fe1db5607a248', 'aseprite', 'Aseprite', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('aseprite', 'bebad9bcda8e35cdae6fe1db5607a248', 'Aseprite', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1033161c698bb552c120bc0e58cfce68', 'bebad9bcda8e35cdae6fe1db5607a248', id, 0, 1 FROM apps WHERE id = 'com.github.libresprite.LibreSprite' OR slug = 'com.github.libresprite.LibreSprite' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '72d56c28551013cce67a72e7ff6c1d88', 'bebad9bcda8e35cdae6fe1db5607a248', id, 0, 2 FROM apps WHERE id = 'com.orama_interactive.Pixelorama' OR slug = 'com.orama_interactive.Pixelorama' LIMIT 1;
-- CDisplayEx
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('532300a6204145a6ac66c40a66f233f5', 'cdisplayex', 'CDisplayEx', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cdisplayex', '532300a6204145a6ac66c40a66f233f5', 'CDisplayEx', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'caee77392a52579ec5be99e201990e00', '532300a6204145a6ac66c40a66f233f5', id, 0, 1 FROM apps WHERE id = 'com.yacreader.YACReader' OR slug = 'com.yacreader.YACReader' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '144ecc0aaf29b5755acd07d6ec07b26f', '532300a6204145a6ac66c40a66f233f5', id, 0, 2 FROM apps WHERE id = 'info.febvre.Komikku' OR slug = 'info.febvre.Komikku' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5b3323d24b993cb848671b6445d17708', '532300a6204145a6ac66c40a66f233f5', id, 0, 3 FROM apps WHERE id = 'app.opencomic.OpenComic' OR slug = 'app.opencomic.OpenComic' LIMIT 1;
-- draw.io
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('780502fb4a4ce6dc9a96f5d730658ffd', 'draw-io', 'draw.io', NULL, (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('drawio', '780502fb4a4ce6dc9a96f5d730658ffd', 'draw.io', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '41f61be22dff9b48eeb0591866e23c19', '780502fb4a4ce6dc9a96f5d730658ffd', id, 1, 1 FROM apps WHERE id = 'com.jgraph.drawio.desktop' OR slug = 'com.jgraph.drawio.desktop' LIMIT 1;
-- Microsoft Visio
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2a9c5c0e4de69ef5765cd309c8f43269', 'microsoft-visio', 'Microsoft Visio', 'Microsoft', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftvisio', '2a9c5c0e4de69ef5765cd309c8f43269', 'Microsoft Visio', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('visio', '2a9c5c0e4de69ef5765cd309c8f43269', 'Visio', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cf0add62596474a15885abebfa065206', '2a9c5c0e4de69ef5765cd309c8f43269', id, 0, 1 FROM apps WHERE id = 'com.jgraph.drawio.desktop' OR slug = 'com.jgraph.drawio.desktop' LIMIT 1;
-- Microsoft Office
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9aa3a7bd745056054d1ad0f25d26aebd', 'microsoft-office', 'Microsoft Office', 'Microsoft', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftoffice', '9aa3a7bd745056054d1ad0f25d26aebd', 'Microsoft Office', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('office', '9aa3a7bd745056054d1ad0f25d26aebd', 'Office', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoft365', '9aa3a7bd745056054d1ad0f25d26aebd', 'Microsoft 365', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('office365', '9aa3a7bd745056054d1ad0f25d26aebd', 'Office 365', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('office2010', '9aa3a7bd745056054d1ad0f25d26aebd', 'Office 2010', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('office2013', '9aa3a7bd745056054d1ad0f25d26aebd', 'Office 2013', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('office2016', '9aa3a7bd745056054d1ad0f25d26aebd', 'Office 2016', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('office2019', '9aa3a7bd745056054d1ad0f25d26aebd', 'Office 2019', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('office2021', '9aa3a7bd745056054d1ad0f25d26aebd', 'Office 2021', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('office2024', '9aa3a7bd745056054d1ad0f25d26aebd', 'Office 2024', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '68a18bc9f1f2193615ae69f81a47952c', '9aa3a7bd745056054d1ad0f25d26aebd', id, 0, 1 FROM apps WHERE id = 'org.libreoffice.LibreOffice' OR slug = 'org.libreoffice.LibreOffice' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bed236b02ecfec343a9f55d189d78b3b', '9aa3a7bd745056054d1ad0f25d26aebd', id, 0, 2 FROM apps WHERE id = 'org.onlyoffice.desktopeditors' OR slug = 'org.onlyoffice.desktopeditors' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6546ba2dfd86a00a111b6943f2491e0e', '9aa3a7bd745056054d1ad0f25d26aebd', id, 0, 3 FROM apps WHERE id = 'com.wps.Office' OR slug = 'com.wps.Office' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4168861abf105b0fdd691ec519d5648b', '9aa3a7bd745056054d1ad0f25d26aebd', id, 0, 4 FROM apps WHERE id = 'cn.wps.wps_365' OR slug = 'cn.wps.wps_365' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2dc8a62813480b4eef47c24432d86341', '9aa3a7bd745056054d1ad0f25d26aebd', id, 0, 5 FROM apps WHERE id = 'org.kde.calligra' OR slug = 'org.kde.calligra' LIMIT 1;
-- Microsoft Word
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('51050ded4cf5e0609e716cc19b967cb2', 'microsoft-word', 'Microsoft Word', 'Microsoft', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftword', '51050ded4cf5e0609e716cc19b967cb2', 'Microsoft Word', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('word', '51050ded4cf5e0609e716cc19b967cb2', 'Word', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('winword', '51050ded4cf5e0609e716cc19b967cb2', 'WINWORD', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e2209ffa75b0e5e7658c77cbfb69bc42', '51050ded4cf5e0609e716cc19b967cb2', id, 0, 1 FROM apps WHERE id = 'org.libreoffice.LibreOffice' OR slug = 'org.libreoffice.LibreOffice' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cec529ac8674d1c5e98a67b65af506f2', '51050ded4cf5e0609e716cc19b967cb2', id, 0, 2 FROM apps WHERE id = 'com.abisource.AbiWord' OR slug = 'com.abisource.AbiWord' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '954385de150dd22a00214f87402c756a', '51050ded4cf5e0609e716cc19b967cb2', id, 0, 3 FROM apps WHERE id = 'org.onlyoffice.desktopeditors' OR slug = 'org.onlyoffice.desktopeditors' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '251b9f2bdc5b33a5bb0d5c077c260dca', '51050ded4cf5e0609e716cc19b967cb2', id, 0, 4 FROM apps WHERE id = 'com.wps.Office' OR slug = 'com.wps.Office' LIMIT 1;
-- Microsoft Excel
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('974c248feb4989b5d379b721b4578cb6', 'microsoft-excel', 'Microsoft Excel', 'Microsoft', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftexcel', '974c248feb4989b5d379b721b4578cb6', 'Microsoft Excel', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('excel', '974c248feb4989b5d379b721b4578cb6', 'Excel', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '20351ff66c7f4c52755c7953bc7afe75', '974c248feb4989b5d379b721b4578cb6', id, 0, 1 FROM apps WHERE id = 'org.libreoffice.LibreOffice' OR slug = 'org.libreoffice.LibreOffice' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1deb1204abcd338c48d4cf11b0c8a3f2', '974c248feb4989b5d379b721b4578cb6', id, 0, 2 FROM apps WHERE id = 'org.onlyoffice.desktopeditors' OR slug = 'org.onlyoffice.desktopeditors' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ed716b770bc8de7a696f2c6a451c175f', '974c248feb4989b5d379b721b4578cb6', id, 0, 3 FROM apps WHERE id = 'com.wps.Office' OR slug = 'com.wps.Office' LIMIT 1;
-- Microsoft PowerPoint
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('08f88fa2e972047497d3e00e69691104', 'microsoft-powerpoint', 'Microsoft PowerPoint', 'Microsoft', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftpowerpoint', '08f88fa2e972047497d3e00e69691104', 'Microsoft PowerPoint', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('powerpoint', '08f88fa2e972047497d3e00e69691104', 'PowerPoint', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '85eb68cf4d75664e3a071ee9a672d13e', '08f88fa2e972047497d3e00e69691104', id, 0, 1 FROM apps WHERE id = 'org.libreoffice.LibreOffice' OR slug = 'org.libreoffice.LibreOffice' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c68c6b4b1048199c5499d9624bc5d4ab', '08f88fa2e972047497d3e00e69691104', id, 0, 2 FROM apps WHERE id = 'org.onlyoffice.desktopeditors' OR slug = 'org.onlyoffice.desktopeditors' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c3fdd1909d5ffcea611eaa2cf9280312', '08f88fa2e972047497d3e00e69691104', id, 0, 3 FROM apps WHERE id = 'com.wps.Office' OR slug = 'com.wps.Office' LIMIT 1;
-- Google Docs
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d01bccb3355644bf9b10f02481ed0bba', 'google-docs', 'Google Docs', 'Google', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('googledocs', 'd01bccb3355644bf9b10f02481ed0bba', 'Google Docs', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '25f32178622be7d81f39d2959728828c', 'd01bccb3355644bf9b10f02481ed0bba', id, 0, 1 FROM apps WHERE id = 'org.libreoffice.LibreOffice' OR slug = 'org.libreoffice.LibreOffice' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5bc4da714f6ff524c13bd8f54ce0ce86', 'd01bccb3355644bf9b10f02481ed0bba', id, 0, 2 FROM apps WHERE id = 'org.onlyoffice.desktopeditors' OR slug = 'org.onlyoffice.desktopeditors' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0858d22c995cda280ad01d42266be864', 'd01bccb3355644bf9b10f02481ed0bba', id, 0, 3 FROM apps WHERE id = 'com.collaboraoffice.Office' OR slug = 'com.collaboraoffice.Office' LIMIT 1;
-- WPS Office
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('61121eeae66d135e8489f24eba8b4247', 'wps-office', 'WPS Office', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('wpsoffice', '61121eeae66d135e8489f24eba8b4247', 'WPS Office', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2f1eb71ea2f2a51f005bd986b92f8b45', '61121eeae66d135e8489f24eba8b4247', id, 1, 1 FROM apps WHERE id = 'com.wps.Office' OR slug = 'com.wps.Office' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c8604fcc1233b2367afd64ec40a156af', '61121eeae66d135e8489f24eba8b4247', id, 1, 2 FROM apps WHERE id = 'cn.wps.wps_365' OR slug = 'cn.wps.wps_365' LIMIT 1;
-- LibreOffice
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('bd499efea0c3804430eeb71816e21945', 'libreoffice', 'LibreOffice', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('libreoffice', 'bd499efea0c3804430eeb71816e21945', 'LibreOffice', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b7a323e97b22af6b8707046c8e4f6bfc', 'bd499efea0c3804430eeb71816e21945', id, 1, 1 FROM apps WHERE id = 'org.libreoffice.LibreOffice' OR slug = 'org.libreoffice.LibreOffice' LIMIT 1;
-- Microsoft Outlook
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('698ed92c896d9dffddaecd2ae8676fea', 'microsoft-outlook', 'Microsoft Outlook', 'Microsoft', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftoutlook', '698ed92c896d9dffddaecd2ae8676fea', 'Microsoft Outlook', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('outlook', '698ed92c896d9dffddaecd2ae8676fea', 'Outlook', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '031d051db5bb929923092e4b7fd2260f', '698ed92c896d9dffddaecd2ae8676fea', id, 0, 1 FROM apps WHERE id = 'org.mozilla.Thunderbird' OR slug = 'org.mozilla.Thunderbird' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '93f379f38beaad06383a44db1ebfb440', '698ed92c896d9dffddaecd2ae8676fea', id, 0, 2 FROM apps WHERE id = 'org.gnome.Evolution' OR slug = 'org.gnome.Evolution' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f23257d8c844d61cadaebb220a7d86c2', '698ed92c896d9dffddaecd2ae8676fea', id, 0, 3 FROM apps WHERE id = 'org.gnome.Geary' OR slug = 'org.gnome.Geary' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9a080a1bf2af95d8932109897b5954d8', '698ed92c896d9dffddaecd2ae8676fea', id, 0, 4 FROM apps WHERE id = 'eu.betterbird.Betterbird' OR slug = 'eu.betterbird.Betterbird' LIMIT 1;
-- Acrobat Reader
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('54300895401344ea6c5d9f169c1d5fef', 'acrobat-reader', 'Acrobat Reader', 'Adobe', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('acrobatreader', '54300895401344ea6c5d9f169c1d5fef', 'Acrobat Reader', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobeacrobatreader', '54300895401344ea6c5d9f169c1d5fef', 'Adobe Acrobat Reader', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobereader', '54300895401344ea6c5d9f169c1d5fef', 'Adobe Reader', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobeacrobatreaderdc', '54300895401344ea6c5d9f169c1d5fef', 'Adobe Acrobat Reader DC', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('acrordrdc', '54300895401344ea6c5d9f169c1d5fef', 'AcroRdrDC', 0);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('acrordr', '54300895401344ea6c5d9f169c1d5fef', 'AcroRdr', 0);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '135932c7af4fdba6439e9d5800630873', '54300895401344ea6c5d9f169c1d5fef', id, 0, 1 FROM apps WHERE id = 'com.adobe.Reader' OR slug = 'com.adobe.Reader' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8fec0cfacb58faa5776117721d28a7fd', '54300895401344ea6c5d9f169c1d5fef', id, 0, 2 FROM apps WHERE id = 'org.kde.okular' OR slug = 'org.kde.okular' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3b80b72d69dd6c430423b89ea27db0b4', '54300895401344ea6c5d9f169c1d5fef', id, 0, 3 FROM apps WHERE id = 'org.gnome.Evince' OR slug = 'org.gnome.Evince' LIMIT 1;
-- Adobe Acrobat
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5fc2821eea5dfb73342938e15776ffb5', 'adobe-acrobat', 'Adobe Acrobat', 'Adobe', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobeacrobat', '5fc2821eea5dfb73342938e15776ffb5', 'Adobe Acrobat', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('acrobat', '5fc2821eea5dfb73342938e15776ffb5', 'Acrobat', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobeacrobatpro', '5fc2821eea5dfb73342938e15776ffb5', 'Adobe Acrobat Pro', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dc229fb40da0a8ac5d2232db387cb8ba', '5fc2821eea5dfb73342938e15776ffb5', id, 0, 1 FROM apps WHERE id = 'com.adobe.Reader' OR slug = 'com.adobe.Reader' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '600e16a716d8371e95dd3b1820026829', '5fc2821eea5dfb73342938e15776ffb5', id, 0, 2 FROM apps WHERE id = 'org.kde.okular' OR slug = 'org.kde.okular' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3651d29e110015a23e78269e52a8eee9', '5fc2821eea5dfb73342938e15776ffb5', id, 0, 3 FROM apps WHERE id = 'org.gnome.Evince' OR slug = 'org.gnome.Evince' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2d83583cdce0175527133d8542b09310', '5fc2821eea5dfb73342938e15776ffb5', id, 0, 4 FROM apps WHERE id = 'net.code_industry.MasterPDFEditor' OR slug = 'net.code_industry.MasterPDFEditor' LIMIT 1;
-- Foxit Reader
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b75e64a7e421b8fcca6dd2fe694d4808', 'foxit-reader', 'Foxit Reader', 'Foxit', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('foxitreader', 'b75e64a7e421b8fcca6dd2fe694d4808', 'Foxit Reader', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('foxitpdfreader', 'b75e64a7e421b8fcca6dd2fe694d4808', 'Foxit PDF Reader', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bb867c9c8bf0d10db2515b059f9a2cb6', 'b75e64a7e421b8fcca6dd2fe694d4808', id, 0, 1 FROM apps WHERE id = 'org.kde.okular' OR slug = 'org.kde.okular' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b536b3887eac91798e9a338844286dbd', 'b75e64a7e421b8fcca6dd2fe694d4808', id, 0, 2 FROM apps WHERE id = 'org.gnome.Evince' OR slug = 'org.gnome.Evince' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c6d7860767a5752356ce1ae097bd41d0', 'b75e64a7e421b8fcca6dd2fe694d4808', id, 0, 3 FROM apps WHERE id = 'com.adobe.Reader' OR slug = 'com.adobe.Reader' LIMIT 1;
-- PDF-XChange
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('eec2c5618bdba28fea69a134b6e599bf', 'pdf-xchange', 'PDF-XChange', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('pdfxchange', 'eec2c5618bdba28fea69a134b6e599bf', 'PDF-XChange', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4a81037caae4f1834ebfe3fca7bc4ed5', 'eec2c5618bdba28fea69a134b6e599bf', id, 0, 1 FROM apps WHERE id = 'org.kde.okular' OR slug = 'org.kde.okular' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2a948d0cbc1caedffc56217bf68c492e', 'eec2c5618bdba28fea69a134b6e599bf', id, 0, 2 FROM apps WHERE id = 'org.gnome.Evince' OR slug = 'org.gnome.Evince' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e68ad892585862d2a8d1a9a4e36db59c', 'eec2c5618bdba28fea69a134b6e599bf', id, 0, 3 FROM apps WHERE id = 'net.code_industry.MasterPDFEditor' OR slug = 'net.code_industry.MasterPDFEditor' LIMIT 1;
-- Evernote
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('11e32756ff1e2e1562c1bfdc507e01e1', 'evernote', 'Evernote', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('evernote', '11e32756ff1e2e1562c1bfdc507e01e1', 'Evernote', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a511d7a6a23a7c0e30a6b0cf0549ea08', '11e32756ff1e2e1562c1bfdc507e01e1', id, 0, 1 FROM apps WHERE id = 'net.cozic.joplin_desktop' OR slug = 'net.cozic.joplin_desktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fea339b38d9a185f5fa0227ae8f59a45', '11e32756ff1e2e1562c1bfdc507e01e1', id, 0, 2 FROM apps WHERE id = 'md.obsidian.Obsidian' OR slug = 'md.obsidian.Obsidian' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3318ad4eb39d5e069d7ad763c9edf69c', '11e32756ff1e2e1562c1bfdc507e01e1', id, 0, 3 FROM apps WHERE id = 'com.logseq.Logseq' OR slug = 'com.logseq.Logseq' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a8b38b48ba488e1af4c46021e415c263', '11e32756ff1e2e1562c1bfdc507e01e1', id, 0, 4 FROM apps WHERE id = 'org.qownnotes.QOwnNotes' OR slug = 'org.qownnotes.QOwnNotes' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9f3e5e4dde176e345487386a59abcdc7', '11e32756ff1e2e1562c1bfdc507e01e1', id, 0, 5 FROM apps WHERE id = 'org.standardnotes.standardnotes' OR slug = 'org.standardnotes.standardnotes' LIMIT 1;
-- OneNote
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('850a08c3c7eebf1ce953e6cd8f715304', 'onenote', 'OneNote', 'Microsoft', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('onenote', '850a08c3c7eebf1ce953e6cd8f715304', 'OneNote', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '80548d871fdd494502580f64fbe5838e', '850a08c3c7eebf1ce953e6cd8f715304', id, 0, 1 FROM apps WHERE id = 'net.cozic.joplin_desktop' OR slug = 'net.cozic.joplin_desktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd65401092e55a5961379f41c41ca37ad', '850a08c3c7eebf1ce953e6cd8f715304', id, 0, 2 FROM apps WHERE id = 'md.obsidian.Obsidian' OR slug = 'md.obsidian.Obsidian' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3ce6e23eab6a0edb04dac5030697b13e', '850a08c3c7eebf1ce953e6cd8f715304', id, 0, 3 FROM apps WHERE id = 'com.logseq.Logseq' OR slug = 'com.logseq.Logseq' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7f61d8e3dcbbbb31b208671451d3b867', '850a08c3c7eebf1ce953e6cd8f715304', id, 0, 4 FROM apps WHERE id = 'com.github.zadam.trilium' OR slug = 'com.github.zadam.trilium' LIMIT 1;
-- Notion
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1a08958f5e274f5372b4abe76c5654f4', 'notion', 'Notion', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('notion', '1a08958f5e274f5372b4abe76c5654f4', 'Notion', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8c29f6d23e1b574047ce9c993abb63d6', '1a08958f5e274f5372b4abe76c5654f4', id, 0, 1 FROM apps WHERE id = 'io.appflowy.AppFlowy' OR slug = 'io.appflowy.AppFlowy' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cfa491fda48394c0a4c2f17faded11c2', '1a08958f5e274f5372b4abe76c5654f4', id, 0, 2 FROM apps WHERE id = 'md.obsidian.Obsidian' OR slug = 'md.obsidian.Obsidian' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8a21c90650c7f3e8ef266aacc4239a15', '1a08958f5e274f5372b4abe76c5654f4', id, 0, 3 FROM apps WHERE id = 'com.logseq.Logseq' OR slug = 'com.logseq.Logseq' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a5042f2e2d726131df969aa459dfae42', '1a08958f5e274f5372b4abe76c5654f4', id, 0, 4 FROM apps WHERE id = 'io.anytype.anytype' OR slug = 'io.anytype.anytype' LIMIT 1;
-- Apple Notes
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2d6564548187da366f9ba7e66a0105c8', 'apple-notes', 'Apple Notes', 'Apple', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('applenotes', '2d6564548187da366f9ba7e66a0105c8', 'Apple Notes', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'da3ed23c91c18d6a65ada474487493de', '2d6564548187da366f9ba7e66a0105c8', id, 0, 1 FROM apps WHERE id = 'net.cozic.joplin_desktop' OR slug = 'net.cozic.joplin_desktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3e6689606c99abf4e379e061d3dbe672', '2d6564548187da366f9ba7e66a0105c8', id, 0, 2 FROM apps WHERE id = 'org.gnome.Notes' OR slug = 'org.gnome.Notes' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'eb7696217b9b0220d40e568cc2ada477', '2d6564548187da366f9ba7e66a0105c8', id, 0, 3 FROM apps WHERE id = 'io.github.nuttyartist.notes' OR slug = 'io.github.nuttyartist.notes' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3b27867833e40d1ef367b885092fe14d', '2d6564548187da366f9ba7e66a0105c8', id, 0, 4 FROM apps WHERE id = 'io.github.lainsce.Notejot' OR slug = 'io.github.lainsce.Notejot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5488072f16054a695ddf034439b98fad', '2d6564548187da366f9ba7e66a0105c8', id, 0, 5 FROM apps WHERE id = 'com.simplenote.Simplenote' OR slug = 'com.simplenote.Simplenote' LIMIT 1;
-- Sticky Notes
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('51210978231b10bbe9e9bd108abb1512', 'sticky-notes', 'Sticky Notes', 'Microsoft', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('stickynotes', '51210978231b10bbe9e9bd108abb1512', 'Sticky Notes', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0afc1e9b79fd684b0c9cbf34ba26c5e4', '51210978231b10bbe9e9bd108abb1512', id, 0, 1 FROM apps WHERE id = 'com.vixalien.sticky' OR slug = 'com.vixalien.sticky' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dac71c27fdc1bbaedf0b4888fe346655', '51210978231b10bbe9e9bd108abb1512', id, 0, 2 FROM apps WHERE id = 'io.github.lainsce.Notejot' OR slug = 'io.github.lainsce.Notejot' LIMIT 1;
-- Todoist
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f6bbb235a54c599da94a6fce6e078ffa', 'todoist', 'Todoist', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('todoist', 'f6bbb235a54c599da94a6fce6e078ffa', 'Todoist', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '85d87cfcf33f7ca7e6de2f89dabe71fa', 'f6bbb235a54c599da94a6fce6e078ffa', id, 1, 1 FROM apps WHERE id = 'com.todoist.Todoist' OR slug = 'com.todoist.Todoist' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '54d8f404ff5410581bc0155f2f41a07a', 'f6bbb235a54c599da94a6fce6e078ffa', id, 0, 2 FROM apps WHERE id = 'io.github.mrvladus.List' OR slug = 'io.github.mrvladus.List' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4a5653a94b646debc8374aee2a2ffa86', 'f6bbb235a54c599da94a6fce6e078ffa', id, 0, 3 FROM apps WHERE id = 'io.github.alainm23.planify' OR slug = 'io.github.alainm23.planify' LIMIT 1;
-- Microsoft To Do
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a0c198067f824984a142b974cd374e75', 'microsoft-to-do', 'Microsoft To Do', 'Microsoft', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsofttodo', 'a0c198067f824984a142b974cd374e75', 'Microsoft To Do', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ba6470b462406ce0f5ed399055d62bf2', 'a0c198067f824984a142b974cd374e75', id, 0, 1 FROM apps WHERE id = 'com.todoist.Todoist' OR slug = 'com.todoist.Todoist' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6209e5f39b0e339f372589a7bc0c2ac4', 'a0c198067f824984a142b974cd374e75', id, 0, 2 FROM apps WHERE id = 'io.github.mrvladus.List' OR slug = 'io.github.mrvladus.List' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e92f299f9c5b0f9aaccc8761982332fe', 'a0c198067f824984a142b974cd374e75', id, 0, 3 FROM apps WHERE id = 'io.github.alainm23.planify' OR slug = 'io.github.alainm23.planify' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8e25a1e839ba11f278891c7faacd5d61', 'a0c198067f824984a142b974cd374e75', id, 0, 4 FROM apps WHERE id = 'dev.edfloreshz.Tasks' OR slug = 'dev.edfloreshz.Tasks' LIMIT 1;
-- Trello
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('feaa1ed674c04a5e0a9938402945817d', 'trello', 'Trello', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('trello', 'feaa1ed674c04a5e0a9938402945817d', 'Trello', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4e66294f20080f0f57d7984860b79209', 'feaa1ed674c04a5e0a9938402945817d', id, 0, 1 FROM apps WHERE id = 'io.github.alainm23.planify' OR slug = 'io.github.alainm23.planify' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5917a6fe0c7b7d39b7498138930a66d6', 'feaa1ed674c04a5e0a9938402945817d', id, 0, 2 FROM apps WHERE id = 'io.appflowy.AppFlowy' OR slug = 'io.appflowy.AppFlowy' LIMIT 1;
-- Google Keep
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f347a8f2205176c3278a4b5b0deee5eb', 'google-keep', 'Google Keep', 'Google', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('googlekeep', 'f347a8f2205176c3278a4b5b0deee5eb', 'Google Keep', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dcda8b273857f70cbf0bbbd6c9061c87', 'f347a8f2205176c3278a4b5b0deee5eb', id, 0, 1 FROM apps WHERE id = 'io.github.mrvladus.List' OR slug = 'io.github.mrvladus.List' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0b50fa30b3fff147c027cc0f2fab3270', 'f347a8f2205176c3278a4b5b0deee5eb', id, 0, 2 FROM apps WHERE id = 'io.github.lainsce.Notejot' OR slug = 'io.github.lainsce.Notejot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'caa256692e146e9bce032011361a75ec', 'f347a8f2205176c3278a4b5b0deee5eb', id, 0, 3 FROM apps WHERE id = 'com.simplenote.Simplenote' OR slug = 'com.simplenote.Simplenote' LIMIT 1;
-- TickTick
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5e49bf6fe0078e97f74ba847da641d05', 'ticktick', 'TickTick', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('ticktick', '5e49bf6fe0078e97f74ba847da641d05', 'TickTick', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '04bd6bbee24c862591e7f41a9ff1680b', '5e49bf6fe0078e97f74ba847da641d05', id, 1, 1 FROM apps WHERE id = 'com.ticktick.TickTick' OR slug = 'com.ticktick.TickTick' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4144425b85c8f56393e5cc19bcc6bcb8', '5e49bf6fe0078e97f74ba847da641d05', id, 0, 2 FROM apps WHERE id = 'io.github.alainm23.planify' OR slug = 'io.github.alainm23.planify' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'df2880249c9b2dbc31b34f7d56094c0c', '5e49bf6fe0078e97f74ba847da641d05', id, 0, 3 FROM apps WHERE id = 'dev.edfloreshz.Tasks' OR slug = 'dev.edfloreshz.Tasks' LIMIT 1;
-- Kindle
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('41e30cf6ee3cbc40ef2e340e2460b759', 'kindle', 'Kindle', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('kindle', '41e30cf6ee3cbc40ef2e340e2460b759', 'Kindle', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e980eef4e205e476f90352f7846e33fc', '41e30cf6ee3cbc40ef2e340e2460b759', id, 0, 1 FROM apps WHERE id = 'com.github.johnfactotum.Foliate' OR slug = 'com.github.johnfactotum.Foliate' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd72456ed19a8624c2727df8cc6ef8608', '41e30cf6ee3cbc40ef2e340e2460b759', id, 0, 2 FROM apps WHERE id = 'rocks.koreader.KOReader' OR slug = 'rocks.koreader.KOReader' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8c8352b2d4b7bb45148aa7d23db476e2', '41e30cf6ee3cbc40ef2e340e2460b759', id, 0, 3 FROM apps WHERE id = 'io.github.troyeguo.koodo-reader' OR slug = 'io.github.troyeguo.koodo-reader' LIMIT 1;
-- calibre
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('13dd33f3b08a04c20254cb58f180df28', 'calibre', 'calibre', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('calibre', '13dd33f3b08a04c20254cb58f180df28', 'calibre', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '50ca267fa49da50f528c1c4fe830741c', '13dd33f3b08a04c20254cb58f180df28', id, 1, 1 FROM apps WHERE id = 'com.calibre_ebook.calibre' OR slug = 'com.calibre_ebook.calibre' LIMIT 1;
-- MindManager
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('dc7e6480c7cbfa8c4c4a876e1dd7a96d', 'mindmanager', 'MindManager', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mindmanager', 'dc7e6480c7cbfa8c4c4a876e1dd7a96d', 'MindManager', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e186eaf0ac3615c6aee361f194768bdc', 'dc7e6480c7cbfa8c4c4a876e1dd7a96d', id, 0, 1 FROM apps WHERE id = 'org.freeplane.App' OR slug = 'org.freeplane.App' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '57b0c55e7bc70b95953a795b277e1b89', 'dc7e6480c7cbfa8c4c4a876e1dd7a96d', id, 0, 2 FROM apps WHERE id = 'com.github.phase1geo.minder' OR slug = 'com.github.phase1geo.minder' LIMIT 1;
-- XMind
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4033feca42584a404c555fa6b68b0c37', 'xmind', 'XMind', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('xmind', '4033feca42584a404c555fa6b68b0c37', 'XMind', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '53f9b10dd40a17444501884a9b3c8bab', '4033feca42584a404c555fa6b68b0c37', id, 1, 1 FROM apps WHERE id = 'net.xmind.XMind' OR slug = 'net.xmind.XMind' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fb97bbb0a38a030328465a1d365ac22a', '4033feca42584a404c555fa6b68b0c37', id, 0, 2 FROM apps WHERE id = 'org.freeplane.App' OR slug = 'org.freeplane.App' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9709c92363cc7f8a34cb0d72c2e8db69', '4033feca42584a404c555fa6b68b0c37', id, 0, 3 FROM apps WHERE id = 'com.github.phase1geo.minder' OR slug = 'com.github.phase1geo.minder' LIMIT 1;
-- Quicken
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('44f1e2c68875a3f46a439d683cba4b92', 'quicken', 'Quicken', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('quicken', '44f1e2c68875a3f46a439d683cba4b92', 'Quicken', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8a8187e6d1665b2f2ee9934a3141e056', '44f1e2c68875a3f46a439d683cba4b92', id, 0, 1 FROM apps WHERE id = 'org.gnucash.GnuCash' OR slug = 'org.gnucash.GnuCash' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '26b80d81acfd83c696412f0c0f9320b1', '44f1e2c68875a3f46a439d683cba4b92', id, 0, 2 FROM apps WHERE id = 'org.kde.kmymoney' OR slug = 'org.kde.kmymoney' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4bf07ca346e12d2ed380bf9dbb7f7c12', '44f1e2c68875a3f46a439d683cba4b92', id, 0, 3 FROM apps WHERE id = 'fr.free.Homebank' OR slug = 'fr.free.Homebank' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9f26457567de7efb5e64ce3fb7f3de30', '44f1e2c68875a3f46a439d683cba4b92', id, 0, 4 FROM apps WHERE id = 'com.actualbudget.actual' OR slug = 'com.actualbudget.actual' LIMIT 1;
-- YNAB
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('daee9a1c26062e0994576d1b8692c4e1', 'ynab', 'YNAB', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('ynab', 'daee9a1c26062e0994576d1b8692c4e1', 'YNAB', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1ff50bd19c350357e0367c359b27d39b', 'daee9a1c26062e0994576d1b8692c4e1', id, 0, 1 FROM apps WHERE id = 'com.actualbudget.actual' OR slug = 'com.actualbudget.actual' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8c657174f565717f189e0c1ff7c160e3', 'daee9a1c26062e0994576d1b8692c4e1', id, 0, 2 FROM apps WHERE id = 'org.gnucash.GnuCash' OR slug = 'org.gnucash.GnuCash' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f77c01a674eb66a42c5ec44f8ecbcff0', 'daee9a1c26062e0994576d1b8692c4e1', id, 0, 3 FROM apps WHERE id = 'fr.free.Homebank' OR slug = 'fr.free.Homebank' LIMIT 1;
-- Google Translate
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('16e8aa4a926c8781db704d66dc3fa663', 'google-translate', 'Google Translate', 'Google', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('googletranslate', '16e8aa4a926c8781db704d66dc3fa663', 'Google Translate', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bbc236b4da76887adffb907f0e8f6f78', '16e8aa4a926c8781db704d66dc3fa663', id, 0, 1 FROM apps WHERE id = 'app.drey.Dialect' OR slug = 'app.drey.Dialect' LIMIT 1;
-- DeepL
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9273888c784fc530ab55695c88045294', 'deepl', 'DeepL', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('deepl', '9273888c784fc530ab55695c88045294', 'DeepL', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '68b748dc89b51581a21078ba6ccd67bb', '9273888c784fc530ab55695c88045294', id, 0, 1 FROM apps WHERE id = 'app.drey.Dialect' OR slug = 'app.drey.Dialect' LIMIT 1;
-- Typora
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4423ab1ab60434ac29b55cb2599fd614', 'typora', 'Typora', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('typora', '4423ab1ab60434ac29b55cb2599fd614', 'Typora', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '60c52ef18816481e5601b05d404871ec', '4423ab1ab60434ac29b55cb2599fd614', id, 1, 1 FROM apps WHERE id = 'io.typora.Typora' OR slug = 'io.typora.Typora' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f239bc14f01e14f60b4b844a6a0a170d', '4423ab1ab60434ac29b55cb2599fd614', id, 0, 2 FROM apps WHERE id = 'com.github.marktext.marktext' OR slug = 'com.github.marktext.marktext' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3434005ae0789e744694c8f5e6646d4a', '4423ab1ab60434ac29b55cb2599fd614', id, 0, 3 FROM apps WHERE id = 'org.gnome.gitlab.somas.Apostrophe' OR slug = 'org.gnome.gitlab.somas.Apostrophe' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ec5199b9aee4c065ac3eee972936f9f1', '4423ab1ab60434ac29b55cb2599fd614', id, 0, 4 FROM apps WHERE id = 'org.kde.ghostwriter' OR slug = 'org.kde.ghostwriter' LIMIT 1;
-- Mark Text
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8389f7861e5e95f0762d3ced2fd67b88', 'mark-text', 'Mark Text', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('marktext', '8389f7861e5e95f0762d3ced2fd67b88', 'Mark Text', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8771b99dc8cf066d40fe3cd2e8d3f0bb', '8389f7861e5e95f0762d3ced2fd67b88', id, 1, 1 FROM apps WHERE id = 'com.github.marktext.marktext' OR slug = 'com.github.marktext.marktext' LIMIT 1;
-- LaTeX
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('82978464630f6b526e956ebdc430c30d', 'latex', 'LaTeX', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('latex', '82978464630f6b526e956ebdc430c30d', 'LaTeX', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('tex', '82978464630f6b526e956ebdc430c30d', 'TeX', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '94235256d765cb83624611c9367b5afa', '82978464630f6b526e956ebdc430c30d', id, 0, 1 FROM apps WHERE id = 'org.texstudio.TeXstudio' OR slug = 'org.texstudio.TeXstudio' LIMIT 1;
-- Overleaf
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4d04347e3e2709e97e2732d7fa870014', 'overleaf', 'Overleaf', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('overleaf', '4d04347e3e2709e97e2732d7fa870014', 'Overleaf', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ce74b0ae3362277dcbc1210e3d0718ed', '4d04347e3e2709e97e2732d7fa870014', id, 0, 1 FROM apps WHERE id = 'org.texstudio.TeXstudio' OR slug = 'org.texstudio.TeXstudio' LIMIT 1;
-- Focus Keeper
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('41f08e50a288b0e6e83e261f7d0d529a', 'focus-keeper', 'Focus Keeper', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('focuskeeper', '41f08e50a288b0e6e83e261f7d0d529a', 'Focus Keeper', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f4c88548e30cafb6bbcd92f384039a0d', '41f08e50a288b0e6e83e261f7d0d529a', id, 0, 1 FROM apps WHERE id = 'org.gnome.Solanum' OR slug = 'org.gnome.Solanum' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'eed5457f8416f15716b0160b8491e835', '41f08e50a288b0e6e83e261f7d0d529a', id, 0, 2 FROM apps WHERE id = 'org.jousse.vincent.Pomodorolm' OR slug = 'org.jousse.vincent.Pomodorolm' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e96e590512c84a7f98706aeb3e92798b', '41f08e50a288b0e6e83e261f7d0d529a', id, 0, 3 FROM apps WHERE id = 'io.github.diegopvlk.Tomatillo' OR slug = 'io.github.diegopvlk.Tomatillo' LIMIT 1;
-- Family Tree Maker
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c9964eca4e90edaa80602272eb30ecd9', 'family-tree-maker', 'Family Tree Maker', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('familytreemaker', 'c9964eca4e90edaa80602272eb30ecd9', 'Family Tree Maker', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4cf7f77c6d78acae0260d71d36d3428b', 'c9964eca4e90edaa80602272eb30ecd9', id, 0, 1 FROM apps WHERE id = 'org.gramps_project.Gramps' OR slug = 'org.gramps_project.Gramps' LIMIT 1;
-- FocusWriter
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e8248c498dd68373f2ffd109ba0b6ecd', 'focuswriter', 'FocusWriter', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('focuswriter', 'e8248c498dd68373f2ffd109ba0b6ecd', 'FocusWriter', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3c88155408f62b67a2b4bb52699a4782', 'e8248c498dd68373f2ffd109ba0b6ecd', id, 1, 1 FROM apps WHERE id = 'org.gottcode.FocusWriter' OR slug = 'org.gottcode.FocusWriter' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '52d6e1ca34d79d92f24d2e90e6a292ed', 'e8248c498dd68373f2ffd109ba0b6ecd', id, 0, 2 FROM apps WHERE id = 'org.gnome.gitlab.somas.Apostrophe' OR slug = 'org.gnome.gitlab.somas.Apostrophe' LIMIT 1;
-- Toggl
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('648b9779522a534ff6d7295b772f9ce3', 'toggl', 'Toggl', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('toggl', '648b9779522a534ff6d7295b772f9ce3', 'Toggl', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5067ea2b1ef6112d7332293f1e576025', '648b9779522a534ff6d7295b772f9ce3', id, 0, 1 FROM apps WHERE id = 'com.super_productivity.SuperProductivity' OR slug = 'com.super_productivity.SuperProductivity' LIMIT 1;
-- Google Chrome
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7070d297cf757b9c03a9333c816616ca', 'google-chrome', 'Google Chrome', 'Google', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('googlechrome', '7070d297cf757b9c03a9333c816616ca', 'Google Chrome', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('chrome', '7070d297cf757b9c03a9333c816616ca', 'Chrome', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e2db7117b70b107e8265a0dac1554fc4', '7070d297cf757b9c03a9333c816616ca', id, 0, 1 FROM apps WHERE id = 'org.mozilla.firefox' OR slug = 'org.mozilla.firefox' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4b9a6feefb992b0630bfe60d5906f54b', '7070d297cf757b9c03a9333c816616ca', id, 1, 2 FROM apps WHERE id = 'com.google.Chrome' OR slug = 'com.google.Chrome' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '742f674c2c997167db35ecb38c918e22', '7070d297cf757b9c03a9333c816616ca', id, 0, 3 FROM apps WHERE id = 'org.chromium.Chromium' OR slug = 'org.chromium.Chromium' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ce3a05a442769d9f3f8112ebf3c0cf34', '7070d297cf757b9c03a9333c816616ca', id, 0, 4 FROM apps WHERE id = 'com.brave.Browser' OR slug = 'com.brave.Browser' LIMIT 1;
-- Microsoft Edge
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9fa24e315e1a9360b15ea07570b14000', 'microsoft-edge', 'Microsoft Edge', 'Microsoft', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftedge', '9fa24e315e1a9360b15ea07570b14000', 'Microsoft Edge', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('edge', '9fa24e315e1a9360b15ea07570b14000', 'Edge', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8c31abaa9da1635689d0c4e05a10a38d', '9fa24e315e1a9360b15ea07570b14000', id, 0, 1 FROM apps WHERE id = 'org.mozilla.firefox' OR slug = 'org.mozilla.firefox' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9b885d652d866964e6dfe8464b584608', '9fa24e315e1a9360b15ea07570b14000', id, 0, 2 FROM apps WHERE id = 'com.brave.Browser' OR slug = 'com.brave.Browser' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c3deff9328372646724d37fa74727da4', '9fa24e315e1a9360b15ea07570b14000', id, 1, 3 FROM apps WHERE id = 'com.microsoft.Edge' OR slug = 'com.microsoft.Edge' LIMIT 1;
-- Internet Explorer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('405e8727edb1e78a455cac261a5a0c18', 'internet-explorer', 'Internet Explorer', 'Microsoft', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('internetexplorer', '405e8727edb1e78a455cac261a5a0c18', 'Internet Explorer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f2d6e22e017d3f73a123868c1dff0de3', '405e8727edb1e78a455cac261a5a0c18', id, 0, 1 FROM apps WHERE id = 'org.mozilla.firefox' OR slug = 'org.mozilla.firefox' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'acd99933862fd210182afea861ae667b', '405e8727edb1e78a455cac261a5a0c18', id, 0, 2 FROM apps WHERE id = 'com.google.Chrome' OR slug = 'com.google.Chrome' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b309b18c2fefd43254775c25c7ce6a61', '405e8727edb1e78a455cac261a5a0c18', id, 0, 3 FROM apps WHERE id = 'com.brave.Browser' OR slug = 'com.brave.Browser' LIMIT 1;
-- Safari
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9bf116e4fa13f41cbe432ea17c518a12', 'safari', 'Safari', 'Apple', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('safari', '9bf116e4fa13f41cbe432ea17c518a12', 'Safari', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b6c2af3040e566e656177069bf274c28', '9bf116e4fa13f41cbe432ea17c518a12', id, 0, 1 FROM apps WHERE id = 'org.mozilla.firefox' OR slug = 'org.mozilla.firefox' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'feb521b303f67510a6167e44620d524f', '9bf116e4fa13f41cbe432ea17c518a12', id, 0, 2 FROM apps WHERE id = 'com.google.Chrome' OR slug = 'com.google.Chrome' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ea00ca268ca75624c937ad93f1ace162', '9bf116e4fa13f41cbe432ea17c518a12', id, 0, 3 FROM apps WHERE id = 'org.gnome.Epiphany' OR slug = 'org.gnome.Epiphany' LIMIT 1;
-- Opera
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('82807e32f908a0e545c7d88c950424d9', 'opera', 'Opera', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('opera', '82807e32f908a0e545c7d88c950424d9', 'Opera', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'aeff64a16c722c3169b8e0b10e0dc105', '82807e32f908a0e545c7d88c950424d9', id, 1, 1 FROM apps WHERE id = 'com.opera.Opera' OR slug = 'com.opera.Opera' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ba388bbf3dd30139e8c9e1ecfb0b9a50', '82807e32f908a0e545c7d88c950424d9', id, 0, 2 FROM apps WHERE id = 'com.brave.Browser' OR slug = 'com.brave.Browser' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '318c8c2c7b6d466219bb682af1cd9c7e', '82807e32f908a0e545c7d88c950424d9', id, 0, 3 FROM apps WHERE id = 'com.vivaldi.Vivaldi' OR slug = 'com.vivaldi.Vivaldi' LIMIT 1;
-- Vivaldi
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('215c33d6a2de23b0732482e2f7baf972', 'vivaldi', 'Vivaldi', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('vivaldi', '215c33d6a2de23b0732482e2f7baf972', 'Vivaldi', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ff8009e0f440f66e77d3dad529ea4440', '215c33d6a2de23b0732482e2f7baf972', id, 1, 1 FROM apps WHERE id = 'com.vivaldi.Vivaldi' OR slug = 'com.vivaldi.Vivaldi' LIMIT 1;
-- Brave
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('bb21354ae31fc7f4a787a6810e04f542', 'brave', 'Brave', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('brave', 'bb21354ae31fc7f4a787a6810e04f542', 'Brave', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f68d1045aa005d9893edc6101bc50fc8', 'bb21354ae31fc7f4a787a6810e04f542', id, 1, 1 FROM apps WHERE id = 'com.brave.Browser' OR slug = 'com.brave.Browser' LIMIT 1;
-- Firefox
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('029a023a5af8b8a599ef2177f3afa085', 'firefox', 'Firefox', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('firefox', '029a023a5af8b8a599ef2177f3afa085', 'Firefox', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mozillafirefox', '029a023a5af8b8a599ef2177f3afa085', 'Mozilla Firefox', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0e2e4a6db4ffb323e024c85eab4dd916', '029a023a5af8b8a599ef2177f3afa085', id, 1, 1 FROM apps WHERE id = 'org.mozilla.firefox' OR slug = 'org.mozilla.firefox' LIMIT 1;
-- Tor Browser
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a1d9d52033ba3e856e522e7f68fe62ad', 'tor-browser', 'Tor Browser', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('torbrowser', 'a1d9d52033ba3e856e522e7f68fe62ad', 'Tor Browser', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f2ec889f3b102a9c72a301e6e02ee74a', 'a1d9d52033ba3e856e522e7f68fe62ad', id, 0, 1 FROM apps WHERE id = 'org.torproject.torbrowser-launcher' OR slug = 'org.torproject.torbrowser-launcher' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0db250ff172eeb923aceafc891ab1782', 'a1d9d52033ba3e856e522e7f68fe62ad', id, 0, 2 FROM apps WHERE id = 'net.mullvad.MullvadBrowser' OR slug = 'net.mullvad.MullvadBrowser' LIMIT 1;
-- Skype
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4666c4f0c09f36b05929ca1eb33b4f32', 'skype', 'Skype', 'Microsoft', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('skype', '4666c4f0c09f36b05929ca1eb33b4f32', 'Skype', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b9b7155f58f5202d71fdc897abb20a63', '4666c4f0c09f36b05929ca1eb33b4f32', id, 0, 1 FROM apps WHERE id = 'org.telegram.desktop' OR slug = 'org.telegram.desktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2e51d1de6e534013c5fd156842d7137a', '4666c4f0c09f36b05929ca1eb33b4f32', id, 0, 2 FROM apps WHERE id = 'net.jami.Jami' OR slug = 'net.jami.Jami' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7e0b0c208eb41a6ff51878ded443e3f0', '4666c4f0c09f36b05929ca1eb33b4f32', id, 0, 3 FROM apps WHERE id = 'us.zoom.Zoom' OR slug = 'us.zoom.Zoom' LIMIT 1;
-- Microsoft Teams
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d1ca0e79e6e903108e0dbe7009155f68', 'microsoft-teams', 'Microsoft Teams', 'Microsoft', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftteams', 'd1ca0e79e6e903108e0dbe7009155f68', 'Microsoft Teams', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('teams', 'd1ca0e79e6e903108e0dbe7009155f68', 'Teams', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('msteams', 'd1ca0e79e6e903108e0dbe7009155f68', 'MS Teams', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7e435feb99bd06f3f424cb33d6129050', 'd1ca0e79e6e903108e0dbe7009155f68', id, 0, 1 FROM apps WHERE id = 'com.github.IsmaelMartinez.teams_for_linux' OR slug = 'com.github.IsmaelMartinez.teams_for_linux' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'de73734d168ab08db0948fa9c4895c4c', 'd1ca0e79e6e903108e0dbe7009155f68', id, 0, 2 FROM apps WHERE id = 'com.slack.Slack' OR slug = 'com.slack.Slack' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b829585fd2ecae7bb990bcc9c6f34705', 'd1ca0e79e6e903108e0dbe7009155f68', id, 0, 3 FROM apps WHERE id = 'com.mattermost.Desktop' OR slug = 'com.mattermost.Desktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '51bcb31a9db5068b3513616f215cc9d1', 'd1ca0e79e6e903108e0dbe7009155f68', id, 0, 4 FROM apps WHERE id = 'us.zoom.Zoom' OR slug = 'us.zoom.Zoom' LIMIT 1;
-- Slack
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('71d263798db4d58f673f0249ed496429', 'slack', 'Slack', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('slack', '71d263798db4d58f673f0249ed496429', 'Slack', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9d276a61b5ea95503aeed6055d8802ab', '71d263798db4d58f673f0249ed496429', id, 1, 1 FROM apps WHERE id = 'com.slack.Slack' OR slug = 'com.slack.Slack' LIMIT 1;
-- Discord
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('22c902b0d104f66a3b658713170d67b5', 'discord', 'Discord', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('discord', '22c902b0d104f66a3b658713170d67b5', 'Discord', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a133bab704ef3dfb2ec62c831e3ed542', '22c902b0d104f66a3b658713170d67b5', id, 1, 1 FROM apps WHERE id = 'com.discordapp.Discord' OR slug = 'com.discordapp.Discord' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '702adc1d62a46688191b9428e89d4fb6', '22c902b0d104f66a3b658713170d67b5', id, 0, 2 FROM apps WHERE id = 'dev.vencord.Vesktop' OR slug = 'dev.vencord.Vesktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e0922ec3fee5f77c502b75b383b5b60c', '22c902b0d104f66a3b658713170d67b5', id, 0, 3 FROM apps WHERE id = 'io.github.gamingdoom.Datcord' OR slug = 'io.github.gamingdoom.Datcord' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6c38ca8e7edda254f89363c9e0de42d7', '22c902b0d104f66a3b658713170d67b5', id, 0, 4 FROM apps WHERE id = 'io.github.milkshiift.GoofCord' OR slug = 'io.github.milkshiift.GoofCord' LIMIT 1;
-- WhatsApp
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('099812a2c2fccb2f82cb4e81b1599052', 'whatsapp', 'WhatsApp', 'Meta', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('whatsapp', '099812a2c2fccb2f82cb4e81b1599052', 'WhatsApp', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b20b91ba7b13b4f849662c5915235fcd', '099812a2c2fccb2f82cb4e81b1599052', id, 0, 1 FROM apps WHERE id = 'org.telegram.desktop' OR slug = 'org.telegram.desktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ee748671edb22982c114e2e3f8205a8b', '099812a2c2fccb2f82cb4e81b1599052', id, 0, 2 FROM apps WHERE id = 'org.signal.Signal' OR slug = 'org.signal.Signal' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b6aea9e75bad7fe2b520a5c192cbef12', '099812a2c2fccb2f82cb4e81b1599052', id, 0, 3 FROM apps WHERE id = 'com.rtosta.zapzap' OR slug = 'com.rtosta.zapzap' LIMIT 1;
-- Telegram
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1cf1e225172f3e840b1ec26ca792c827', 'telegram', 'Telegram', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('telegram', '1cf1e225172f3e840b1ec26ca792c827', 'Telegram', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('telegramdesktop', '1cf1e225172f3e840b1ec26ca792c827', 'Telegram Desktop', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '95721b13d9cb7a11338ae08f3a7c3f38', '1cf1e225172f3e840b1ec26ca792c827', id, 1, 1 FROM apps WHERE id = 'org.telegram.desktop' OR slug = 'org.telegram.desktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6f3374d7e8656963c28d0e670b1af80e', '1cf1e225172f3e840b1ec26ca792c827', id, 0, 2 FROM apps WHERE id = 'io.github.kukuruzka165.materialgram' OR slug = 'io.github.kukuruzka165.materialgram' LIMIT 1;
-- Signal
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d56cbd5906db5cd66e1807fea02659f6', 'signal', 'Signal', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('signal', 'd56cbd5906db5cd66e1807fea02659f6', 'Signal', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2c568a940cbf9970e843554da4994fb8', 'd56cbd5906db5cd66e1807fea02659f6', id, 1, 1 FROM apps WHERE id = 'org.signal.Signal' OR slug = 'org.signal.Signal' LIMIT 1;
-- Viber
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6614fc881daccd54f630421cc41ceb31', 'viber', 'Viber', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('viber', '6614fc881daccd54f630421cc41ceb31', 'Viber', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1013a10a1f2e9ae95b5dfe554d33b361', '6614fc881daccd54f630421cc41ceb31', id, 1, 1 FROM apps WHERE id = 'com.viber.Viber' OR slug = 'com.viber.Viber' LIMIT 1;
-- WeChat
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b5570a8eb6eb020b554ea15ce5de4bde', 'wechat', 'WeChat', 'Tencent', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('wechat', 'b5570a8eb6eb020b554ea15ce5de4bde', 'WeChat', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '93c8e8ec1bf1209a5cd1dc7054d0fcd1', 'b5570a8eb6eb020b554ea15ce5de4bde', id, 1, 1 FROM apps WHERE id = 'com.tencent.WeChat' OR slug = 'com.tencent.WeChat' LIMIT 1;
-- Line
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2824000fc7a2b3e8a1069cbe7f17ca44', 'line', 'Line', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('line', '2824000fc7a2b3e8a1069cbe7f17ca44', 'Line', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '90fa60b1b0f6a35c0d229eec44704329', '2824000fc7a2b3e8a1069cbe7f17ca44', id, 0, 1 FROM apps WHERE id = 'org.telegram.desktop' OR slug = 'org.telegram.desktop' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9b5c6b11f25f9709d97dbc055e647b29', '2824000fc7a2b3e8a1069cbe7f17ca44', id, 0, 2 FROM apps WHERE id = 'org.signal.Signal' OR slug = 'org.signal.Signal' LIMIT 1;
-- Facebook Messenger
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('63890b7057eff5e4fcd4486701fa0cb2', 'facebook-messenger', 'Facebook Messenger', 'Meta', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('facebookmessenger', '63890b7057eff5e4fcd4486701fa0cb2', 'Facebook Messenger', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('messenger', '63890b7057eff5e4fcd4486701fa0cb2', 'Messenger', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a515289112394fc7297af89720f3c800', '63890b7057eff5e4fcd4486701fa0cb2', id, 0, 1 FROM apps WHERE id = 'com.sindresorhus.Caprine' OR slug = 'com.sindresorhus.Caprine' LIMIT 1;
-- Matrix
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2b7f2c1557eeac671582d2c379c38016', 'matrix', 'Matrix', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('matrix', '2b7f2c1557eeac671582d2c379c38016', 'Matrix', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b352de423da72b05a512c9e5364ac798', '2b7f2c1557eeac671582d2c379c38016', id, 0, 1 FROM apps WHERE id = 'org.gnome.Fractal' OR slug = 'org.gnome.Fractal' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd7c7e7b37771698e349e2b0cb4d84498', '2b7f2c1557eeac671582d2c379c38016', id, 0, 2 FROM apps WHERE id = 'im.riot.Riot' OR slug = 'im.riot.Riot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '313566876ad6da22e12f955ec32909f3', '2b7f2c1557eeac671582d2c379c38016', id, 0, 3 FROM apps WHERE id = 'im.fluffychat.Fluffychat' OR slug = 'im.fluffychat.Fluffychat' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '65a502ef2bc31934ab0582bbb6955635', '2b7f2c1557eeac671582d2c379c38016', id, 0, 4 FROM apps WHERE id = 'org.kde.neochat' OR slug = 'org.kde.neochat' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4f6fc581c5a707a2b4c546bd20170ad7', '2b7f2c1557eeac671582d2c379c38016', id, 0, 5 FROM apps WHERE id = 'in.cinny.Cinny' OR slug = 'in.cinny.Cinny' LIMIT 1;
-- IRC
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3e7e60db3bb1a3ca23c7036813ac2d4a', 'irc', 'IRC', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('irc', '3e7e60db3bb1a3ca23c7036813ac2d4a', 'IRC', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '00643a9d7bea0480fea3d6a673a8391e', '3e7e60db3bb1a3ca23c7036813ac2d4a', id, 0, 1 FROM apps WHERE id = 'org.gnome.Fractal' OR slug = 'org.gnome.Fractal' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bf51554c87078e3b1b769cdb9ee0f232', '3e7e60db3bb1a3ca23c7036813ac2d4a', id, 0, 2 FROM apps WHERE id = 'org.squidowl.halloy' OR slug = 'org.squidowl.halloy' LIMIT 1;
-- Rocket.Chat
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4dc1d793d68edcf4fed23aa355bf3e2d', 'rocket-chat', 'Rocket.Chat', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('rocketchat', '4dc1d793d68edcf4fed23aa355bf3e2d', 'Rocket.Chat', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3ce235b0c41e87a4e5cd51de03389ad4', '4dc1d793d68edcf4fed23aa355bf3e2d', id, 1, 1 FROM apps WHERE id = 'chat.rocket.RocketChat' OR slug = 'chat.rocket.RocketChat' LIMIT 1;
-- Gmail
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('835f8dbec319b4bff8654dc39b04435f', 'gmail', 'Gmail', 'Google', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('gmail', '835f8dbec319b4bff8654dc39b04435f', 'Gmail', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '15ef01ff7f4a6c19b13f65980b59fdf4', '835f8dbec319b4bff8654dc39b04435f', id, 0, 1 FROM apps WHERE id = 'org.mozilla.Thunderbird' OR slug = 'org.mozilla.Thunderbird' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6fcb76d37968206fbd519341bc33587f', '835f8dbec319b4bff8654dc39b04435f', id, 0, 2 FROM apps WHERE id = 'org.gnome.Geary' OR slug = 'org.gnome.Geary' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dbf9d6628608bdb3ccda881ae65f6150', '835f8dbec319b4bff8654dc39b04435f', id, 0, 3 FROM apps WHERE id = 'org.gnome.Evolution' OR slug = 'org.gnome.Evolution' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b40369a35da295d529c0bd744a69079e', '835f8dbec319b4bff8654dc39b04435f', id, 0, 4 FROM apps WHERE id = 'eu.betterbird.Betterbird' OR slug = 'eu.betterbird.Betterbird' LIMIT 1;
-- Thunderbird
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7b31653725be080caff536bc4981ef9b', 'thunderbird', 'Thunderbird', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('thunderbird', '7b31653725be080caff536bc4981ef9b', 'Thunderbird', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'aebd126c90f59b3c51d3db7c471fb1d2', '7b31653725be080caff536bc4981ef9b', id, 1, 1 FROM apps WHERE id = 'org.mozilla.Thunderbird' OR slug = 'org.mozilla.Thunderbird' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6cabf2f7cfb8d726db036508aee30dd6', '7b31653725be080caff536bc4981ef9b', id, 0, 2 FROM apps WHERE id = 'eu.betterbird.Betterbird' OR slug = 'eu.betterbird.Betterbird' LIMIT 1;
-- Mailbird
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4e96dd64667d79a09749c295b3935429', 'mailbird', 'Mailbird', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mailbird', '4e96dd64667d79a09749c295b3935429', 'Mailbird', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b95320c71e4d2b421d668b185d24ad3f', '4e96dd64667d79a09749c295b3935429', id, 0, 1 FROM apps WHERE id = 'org.mozilla.Thunderbird' OR slug = 'org.mozilla.Thunderbird' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f4ccd86c1d10fea3f01808b4c043474b', '4e96dd64667d79a09749c295b3935429', id, 0, 2 FROM apps WHERE id = 'org.gnome.Geary' OR slug = 'org.gnome.Geary' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5324445123f8d94455f418770ac4cd76', '4e96dd64667d79a09749c295b3935429', id, 0, 3 FROM apps WHERE id = 'eu.betterbird.Betterbird' OR slug = 'eu.betterbird.Betterbird' LIMIT 1;
-- ProtonMail
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('53f757b75e415ccebb63098f56dd8354', 'protonmail', 'ProtonMail', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('protonmail', '53f757b75e415ccebb63098f56dd8354', 'ProtonMail', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '456e90eadd7516025fa264561573f75d', '53f757b75e415ccebb63098f56dd8354', id, 0, 1 FROM apps WHERE id = 'ch.protonmail.protonmail-bridge' OR slug = 'ch.protonmail.protonmail-bridge' LIMIT 1;
-- uTorrent
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('08ee8192211979bb71acce003ab6c0e2', 'utorrent', 'uTorrent', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('utorrent', '08ee8192211979bb71acce003ab6c0e2', 'uTorrent', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9411c020c50acbc87ee1de461303e17b', '08ee8192211979bb71acce003ab6c0e2', id, 0, 1 FROM apps WHERE id = 'org.qbittorrent.qBittorrent' OR slug = 'org.qbittorrent.qBittorrent' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e30cb8679308236b79c60d0816a30995', '08ee8192211979bb71acce003ab6c0e2', id, 0, 2 FROM apps WHERE id = 'org.kde.ktorrent' OR slug = 'org.kde.ktorrent' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f73a7d6c3a006e0d90c6417d544a4710', '08ee8192211979bb71acce003ab6c0e2', id, 0, 3 FROM apps WHERE id = 'de.haeckerfelix.Fragments' OR slug = 'de.haeckerfelix.Fragments' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '38c845a669254eb9933a728f20edff4d', '08ee8192211979bb71acce003ab6c0e2', id, 0, 4 FROM apps WHERE id = 'org.deluge_torrent.deluge' OR slug = 'org.deluge_torrent.deluge' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bf5675e968055027dc722bb4cc1e4a26', '08ee8192211979bb71acce003ab6c0e2', id, 0, 5 FROM apps WHERE id = 'com.pikatorrent.PikaTorrent' OR slug = 'com.pikatorrent.PikaTorrent' LIMIT 1;
-- BitTorrent
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6b276401b135db3faa0dc41c14046610', 'bittorrent', 'BitTorrent', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('bittorrent', '6b276401b135db3faa0dc41c14046610', 'BitTorrent', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9997c666767197914d0ee69bd328d6d3', '6b276401b135db3faa0dc41c14046610', id, 0, 1 FROM apps WHERE id = 'org.qbittorrent.qBittorrent' OR slug = 'org.qbittorrent.qBittorrent' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0488d6c23802a6add473dc010201fd29', '6b276401b135db3faa0dc41c14046610', id, 0, 2 FROM apps WHERE id = 'org.kde.ktorrent' OR slug = 'org.kde.ktorrent' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'eca30a6b640dc8bbffb819d7e7b22c25', '6b276401b135db3faa0dc41c14046610', id, 0, 3 FROM apps WHERE id = 'org.deluge_torrent.deluge' OR slug = 'org.deluge_torrent.deluge' LIMIT 1;
-- qBittorrent
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('72852852e5fb486cd1f194576a86751e', 'qbittorrent', 'qBittorrent', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('qbittorrent', '72852852e5fb486cd1f194576a86751e', 'qBittorrent', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0fa715d0700a96724b1b26daa5089bb1', '72852852e5fb486cd1f194576a86751e', id, 1, 1 FROM apps WHERE id = 'org.qbittorrent.qBittorrent' OR slug = 'org.qbittorrent.qBittorrent' LIMIT 1;
-- Internet Download Manager
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('49c4074b9d181daaaff879b7d00561d4', 'internet-download-manager', 'Internet Download Manager', 'Tonec', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('internetdownloadmanager', '49c4074b9d181daaaff879b7d00561d4', 'Internet Download Manager', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('idm', '49c4074b9d181daaaff879b7d00561d4', 'IDM', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('idman', '49c4074b9d181daaaff879b7d00561d4', 'idman', 0);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '46e8fbb60e6e8ce74b6cf83670bcb4ae', '49c4074b9d181daaaff879b7d00561d4', id, 0, 1 FROM apps WHERE id = 'org.freedownloadmanager.Manager' OR slug = 'org.freedownloadmanager.Manager' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8d1fc44f30b46688000ef902a00d2afb', '49c4074b9d181daaaff879b7d00561d4', id, 0, 2 FROM apps WHERE id = 'net.agalwood.Motrix' OR slug = 'net.agalwood.Motrix' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '433de08a96643aa431f1e46b7a29a292', '49c4074b9d181daaaff879b7d00561d4', id, 0, 3 FROM apps WHERE id = 'io.github.giantpinkrobots.varia' OR slug = 'io.github.giantpinkrobots.varia' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'df87a1ce06e0ad92ef546114bb30b6aa', '49c4074b9d181daaaff879b7d00561d4', id, 0, 4 FROM apps WHERE id = 'com.github.gabutakut.gabutdm' OR slug = 'com.github.gabutakut.gabutdm' LIMIT 1;
-- JDownloader
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('aef6cc3cb5cd339920430aaa91e2f664', 'jdownloader', 'JDownloader', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('jdownloader', 'aef6cc3cb5cd339920430aaa91e2f664', 'JDownloader', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cece5cd12c200f9438e4818447cb1548', 'aef6cc3cb5cd339920430aaa91e2f664', id, 1, 1 FROM apps WHERE id = 'org.jdownloader.JDownloader' OR slug = 'org.jdownloader.JDownloader' LIMIT 1;
-- FileZilla
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2ed18f69e4d3b056ac53fda8f2f6b1e5', 'filezilla', 'FileZilla', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('filezilla', '2ed18f69e4d3b056ac53fda8f2f6b1e5', 'FileZilla', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3709189ae6ddd5c80ed89d5c5673a767', '2ed18f69e4d3b056ac53fda8f2f6b1e5', id, 1, 1 FROM apps WHERE id = 'org.filezillaproject.Filezilla' OR slug = 'org.filezillaproject.Filezilla' LIMIT 1;
-- WinSCP
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3485b10499a2a4f1bc62b6b184b01a3b', 'winscp', 'WinSCP', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('winscp', '3485b10499a2a4f1bc62b6b184b01a3b', 'WinSCP', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c884c622ac02025b94de45274a3127f4', '3485b10499a2a4f1bc62b6b184b01a3b', id, 0, 1 FROM apps WHERE id = 'org.filezillaproject.Filezilla' OR slug = 'org.filezillaproject.Filezilla' LIMIT 1;
-- TeamViewer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('41ee5d4dde4e70490ed994523d5bdb03', 'teamviewer', 'TeamViewer', 'TeamViewer', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('teamviewer', '41ee5d4dde4e70490ed994523d5bdb03', 'TeamViewer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ed08f909c6460d625bf6dc0a5fe176a0', '41ee5d4dde4e70490ed994523d5bdb03', id, 0, 1 FROM apps WHERE id = 'com.anydesk.Anydesk' OR slug = 'com.anydesk.Anydesk' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ec4bf69fbcea5cff15b3c4e811461e8c', '41ee5d4dde4e70490ed994523d5bdb03', id, 0, 2 FROM apps WHERE id = 'org.remmina.Remmina' OR slug = 'org.remmina.Remmina' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '27b26e0196cf8199a717c7a8863d1ecf', '41ee5d4dde4e70490ed994523d5bdb03', id, 0, 3 FROM apps WHERE id = 'com.rustdesk.RustDesk' OR slug = 'com.rustdesk.RustDesk' LIMIT 1;
-- AnyDesk
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('beabe63c20890f236bcbd74933e8d84a', 'anydesk', 'AnyDesk', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('anydesk', 'beabe63c20890f236bcbd74933e8d84a', 'AnyDesk', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2248f033ec910ee518f073595f81d399', 'beabe63c20890f236bcbd74933e8d84a', id, 1, 1 FROM apps WHERE id = 'com.anydesk.Anydesk' OR slug = 'com.anydesk.Anydesk' LIMIT 1;
-- Remote Desktop
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c467150c7337b06c0745196b43b78103', 'remote-desktop', 'Remote Desktop', 'Microsoft', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('remotedesktop', 'c467150c7337b06c0745196b43b78103', 'Remote Desktop', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b73a34d3fd8090d3a6f6b444b7f5c3a4', 'c467150c7337b06c0745196b43b78103', id, 0, 1 FROM apps WHERE id = 'org.remmina.Remmina' OR slug = 'org.remmina.Remmina' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c449291a6e34d62da5212dc4f0155f9a', 'c467150c7337b06c0745196b43b78103', id, 0, 2 FROM apps WHERE id = 'com.anydesk.Anydesk' OR slug = 'com.anydesk.Anydesk' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3e92b242bf5efc635bf549c81be738f5', 'c467150c7337b06c0745196b43b78103', id, 0, 3 FROM apps WHERE id = 'com.rustdesk.RustDesk' OR slug = 'com.rustdesk.RustDesk' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9e189ef03f9efd8d62263855ebfc47b8', 'c467150c7337b06c0745196b43b78103', id, 0, 4 FROM apps WHERE id = 'com.devolutions.remotedesktopmanager' OR slug = 'com.devolutions.remotedesktopmanager' LIMIT 1;
-- Parsec
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('670c0360bc1c484c70f553aeac3a7239', 'parsec', 'Parsec', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('parsec', '670c0360bc1c484c70f553aeac3a7239', 'Parsec', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e9137ad091d6dc89c87be6255b650fae', '670c0360bc1c484c70f553aeac3a7239', id, 1, 1 FROM apps WHERE id = 'com.parsecgaming.parsec' OR slug = 'com.parsecgaming.parsec' LIMIT 1;
-- RustDesk
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b624ecacda81fa55aa10936ef90ee8b9', 'rustdesk', 'RustDesk', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('rustdesk', 'b624ecacda81fa55aa10936ef90ee8b9', 'RustDesk', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a8ff817fce16e3a4a7af00cc5ac532fc', 'b624ecacda81fa55aa10936ef90ee8b9', id, 1, 1 FROM apps WHERE id = 'com.rustdesk.RustDesk' OR slug = 'com.rustdesk.RustDesk' LIMIT 1;
-- Visual Studio Code
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ba10270fa731e53fc127f92b816770f1', 'visual-studio-code', 'Visual Studio Code', 'Microsoft', (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('visualstudiocode', 'ba10270fa731e53fc127f92b816770f1', 'Visual Studio Code', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('vscode', 'ba10270fa731e53fc127f92b816770f1', 'VS Code', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('vscodeuser', 'ba10270fa731e53fc127f92b816770f1', 'VSCodeUser', 0);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '80d872a78c18e05ea688bd4bd76f8369', 'ba10270fa731e53fc127f92b816770f1', id, 1, 1 FROM apps WHERE id = 'com.visualstudio.code' OR slug = 'com.visualstudio.code' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9d9cb176db712609fa10aef48d19f93c', 'ba10270fa731e53fc127f92b816770f1', id, 0, 2 FROM apps WHERE id = 'com.vscodium.codium' OR slug = 'com.vscodium.codium' LIMIT 1;
-- Visual Studio
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8802f8a7b6c160b4058ccaca5bd655b5', 'visual-studio', 'Visual Studio', 'Microsoft', (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('visualstudio', '8802f8a7b6c160b4058ccaca5bd655b5', 'Visual Studio', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '21e84226ef4488e2ffdfe12c676220e7', '8802f8a7b6c160b4058ccaca5bd655b5', id, 0, 1 FROM apps WHERE id = 'com.visualstudio.code' OR slug = 'com.visualstudio.code' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e23e315cf57b91b5ddc952fcda4caad1', '8802f8a7b6c160b4058ccaca5bd655b5', id, 0, 2 FROM apps WHERE id = 'com.jetbrains.Rider' OR slug = 'com.jetbrains.Rider' LIMIT 1;
-- Sublime Text
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3864788d5e4657056dfa3265a66b98e7', 'sublime-text', 'Sublime Text', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('sublimetext', '3864788d5e4657056dfa3265a66b98e7', 'Sublime Text', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cecc36a0cca4ef79a14d05618105dadf', '3864788d5e4657056dfa3265a66b98e7', id, 1, 1 FROM apps WHERE id = 'com.sublimehq.SublimeText' OR slug = 'com.sublimehq.SublimeText' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ec77e04d6db4246c7661563233dc9929', '3864788d5e4657056dfa3265a66b98e7', id, 0, 2 FROM apps WHERE id = 'com.visualstudio.code' OR slug = 'com.visualstudio.code' LIMIT 1;
-- Notepad++
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('102f0e890e3c993741b303b7d3825e13', 'notepad-plus-plus', 'Notepad++', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('notepad++', '102f0e890e3c993741b303b7d3825e13', 'Notepad++', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('npp', '102f0e890e3c993741b303b7d3825e13', 'npp', 0);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6526157808579f82e4a41c0c21eea86a', '102f0e890e3c993741b303b7d3825e13', id, 0, 1 FROM apps WHERE id = 'org.kde.kate' OR slug = 'org.kde.kate' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a4d87a42d27d16ccb58602cd7fed43e3', '102f0e890e3c993741b303b7d3825e13', id, 0, 2 FROM apps WHERE id = 'org.kde.kwrite' OR slug = 'org.kde.kwrite' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '78b714e436015ce179055a14f0298b21', '102f0e890e3c993741b303b7d3825e13', id, 0, 3 FROM apps WHERE id = 'org.gnome.TextEditor' OR slug = 'org.gnome.TextEditor' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '98746a62756f42806f4adc8349fcef9a', '102f0e890e3c993741b303b7d3825e13', id, 0, 4 FROM apps WHERE id = 'com.github.dail8859.NotepadNext' OR slug = 'com.github.dail8859.NotepadNext' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '455b397db3dcd8a645156be1504cf2e8', '102f0e890e3c993741b303b7d3825e13', id, 0, 5 FROM apps WHERE id = 'org.gnome.gedit' OR slug = 'org.gnome.gedit' LIMIT 1;
-- Notepad
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c7275e2247d5749f36f0e85838b94824', 'notepad', 'Notepad', 'Microsoft', (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('notepad', 'c7275e2247d5749f36f0e85838b94824', 'Notepad', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '851028618ee13420f45456274a5018e3', 'c7275e2247d5749f36f0e85838b94824', id, 0, 1 FROM apps WHERE id = 'org.gnome.TextEditor' OR slug = 'org.gnome.TextEditor' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '13b1bb475aafc1fc8c6f791ca2b195dc', 'c7275e2247d5749f36f0e85838b94824', id, 0, 2 FROM apps WHERE id = 'org.kde.kate' OR slug = 'org.kde.kate' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f6074d0a6d34a53f607ab432fa22c8a6', 'c7275e2247d5749f36f0e85838b94824', id, 0, 3 FROM apps WHERE id = 'org.gnome.gedit' OR slug = 'org.gnome.gedit' LIMIT 1;
-- Atom
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('24f4129e141e706f8748592d97dee311', 'atom', 'Atom', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('atom', '24f4129e141e706f8748592d97dee311', 'Atom', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b2958485aeb484ef9dcacc5f94138867', '24f4129e141e706f8748592d97dee311', id, 0, 1 FROM apps WHERE id = 'com.visualstudio.code' OR slug = 'com.visualstudio.code' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1129a13d6ec9f58881e541e9e48da61e', '24f4129e141e706f8748592d97dee311', id, 0, 2 FROM apps WHERE id = 'com.vscodium.codium' OR slug = 'com.vscodium.codium' LIMIT 1;
-- IntelliJ IDEA
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9e295e9e80f2a567c7d7949c5fe5b5fe', 'intellij-idea', 'IntelliJ IDEA', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('intellijidea', '9e295e9e80f2a567c7d7949c5fe5b5fe', 'IntelliJ IDEA', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c791a2c0513ab1c926ae667e6639dc43', '9e295e9e80f2a567c7d7949c5fe5b5fe', id, 1, 1 FROM apps WHERE id = 'com.jetbrains.IntelliJ-IDEA-Community' OR slug = 'com.jetbrains.IntelliJ-IDEA-Community' LIMIT 1;
-- PyCharm
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('133f2a0fced5dcb006b6648a9aaaaf0b', 'pycharm', 'PyCharm', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('pycharm', '133f2a0fced5dcb006b6648a9aaaaf0b', 'PyCharm', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '29621acfebdf7ab147e7038c7ea0e96f', '133f2a0fced5dcb006b6648a9aaaaf0b', id, 1, 1 FROM apps WHERE id = 'com.jetbrains.PyCharm-Professional' OR slug = 'com.jetbrains.PyCharm-Professional' LIMIT 1;
-- Android Studio
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('47ae54925723ce322b9ed940bc20910c', 'android-studio', 'Android Studio', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('androidstudio', '47ae54925723ce322b9ed940bc20910c', 'Android Studio', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2e445fbee05a24b3abe8e08d48d4f9d4', '47ae54925723ce322b9ed940bc20910c', id, 1, 1 FROM apps WHERE id = 'com.google.AndroidStudio' OR slug = 'com.google.AndroidStudio' LIMIT 1;
-- Eclipse
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ff4be31f9489c076bda6075e1305b34b', 'eclipse', 'Eclipse', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('eclipse', 'ff4be31f9489c076bda6075e1305b34b', 'Eclipse', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '56cc9fa373f66e97fe9b9d9e22756b97', 'ff4be31f9489c076bda6075e1305b34b', id, 1, 1 FROM apps WHERE id = 'org.eclipse.Java' OR slug = 'org.eclipse.Java' LIMIT 1;
-- Arduino IDE
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('43b8da74a2b21a6ca0dd05937e5fb4c3', 'arduino-ide', 'Arduino IDE', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('arduinoide', '43b8da74a2b21a6ca0dd05937e5fb4c3', 'Arduino IDE', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7a2de1309e27d3c38edf7c1f8b16ab12', '43b8da74a2b21a6ca0dd05937e5fb4c3', id, 1, 1 FROM apps WHERE id = 'cc.arduino.arduinoide' OR slug = 'cc.arduino.arduinoide' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fd8411eb901679c341c2a8d38e1a0fa7', '43b8da74a2b21a6ca0dd05937e5fb4c3', id, 0, 2 FROM apps WHERE id = 'cc.arduino.IDE2' OR slug = 'cc.arduino.IDE2' LIMIT 1;
-- PuTTY
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('75d1711bdbd0eb188afb350ec7f44796', 'putty', 'PuTTY', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('putty', '75d1711bdbd0eb188afb350ec7f44796', 'PuTTY', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3e09df2ef13a5ee1896c61c088ef4c66', '75d1711bdbd0eb188afb350ec7f44796', id, 1, 1 FROM apps WHERE id = 'uk.org.greenend.chiark.sgtatham.putty' OR slug = 'uk.org.greenend.chiark.sgtatham.putty' LIMIT 1;
-- PowerShell
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4de76e2635c0c5cb8956ecc1c9419ee5', 'powershell', 'PowerShell', 'Microsoft', (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('powershell', '4de76e2635c0c5cb8956ecc1c9419ee5', 'PowerShell', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2092ebcc2c9c18993f31e4651ae8f992', '4de76e2635c0c5cb8956ecc1c9419ee5', id, 0, 1 FROM apps WHERE id = 'org.wezfurlong.wezterm' OR slug = 'org.wezfurlong.wezterm' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e21a852ac315c90155aa39e3a99ad6a2', '4de76e2635c0c5cb8956ecc1c9419ee5', id, 0, 2 FROM apps WHERE id = 'org.kde.konsole' OR slug = 'org.kde.konsole' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1738cd2fb27924d68aa3020a438469d6', '4de76e2635c0c5cb8956ecc1c9419ee5', id, 0, 3 FROM apps WHERE id = 'app.devsuite.Ptyxis' OR slug = 'app.devsuite.Ptyxis' LIMIT 1;
-- Windows Terminal
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c1e934e202e789b2f86783c9726cb78e', 'windows-terminal', 'Windows Terminal', 'Microsoft', (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsterminal', 'c1e934e202e789b2f86783c9726cb78e', 'Windows Terminal', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd707e9f3deaa12340c7b066082dfd34b', 'c1e934e202e789b2f86783c9726cb78e', id, 0, 1 FROM apps WHERE id = 'org.wezfurlong.wezterm' OR slug = 'org.wezfurlong.wezterm' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8a8a14ac3c4ab980258a787e231cca0b', 'c1e934e202e789b2f86783c9726cb78e', id, 0, 2 FROM apps WHERE id = 'org.kde.konsole' OR slug = 'org.kde.konsole' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0cbfb06fa1a024c56a2df34ae06f76fd', 'c1e934e202e789b2f86783c9726cb78e', id, 0, 3 FROM apps WHERE id = 'app.devsuite.Ptyxis' OR slug = 'app.devsuite.Ptyxis' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd0d172de0de95d73c0301063cfca98ab', 'c1e934e202e789b2f86783c9726cb78e', id, 0, 4 FROM apps WHERE id = 'org.kde.yakuake' OR slug = 'org.kde.yakuake' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '267aa9d0da329a4a2ef952d54c14b7fc', 'c1e934e202e789b2f86783c9726cb78e', id, 0, 5 FROM apps WHERE id = 'org.contourterminal.Contour' OR slug = 'org.contourterminal.Contour' LIMIT 1;
-- iTerm2
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('06e7d6cdae39cc7558fb303786a05e49', 'iterm2', 'iTerm2', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('iterm2', '06e7d6cdae39cc7558fb303786a05e49', 'iTerm2', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e5c109f05cf4ee0fb5db7fca615af8ad', '06e7d6cdae39cc7558fb303786a05e49', id, 0, 1 FROM apps WHERE id = 'org.wezfurlong.wezterm' OR slug = 'org.wezfurlong.wezterm' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd1c3969208523ce3723d85202e77e1d5', '06e7d6cdae39cc7558fb303786a05e49', id, 0, 2 FROM apps WHERE id = 'org.kde.konsole' OR slug = 'org.kde.konsole' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cc2668e85d53d9f5af35debb938a9873', '06e7d6cdae39cc7558fb303786a05e49', id, 0, 3 FROM apps WHERE id = 'app.devsuite.Ptyxis' OR slug = 'app.devsuite.Ptyxis' LIMIT 1;
-- Git GUI
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('32180c7319db46b73f9b03bedd290958', 'git-gui', 'Git GUI', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('gitgui', '32180c7319db46b73f9b03bedd290958', 'Git GUI', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '81850bf2c0f0501d4d44da981b39291b', '32180c7319db46b73f9b03bedd290958', id, 0, 1 FROM apps WHERE id = 'com.axosoft.GitKraken' OR slug = 'com.axosoft.GitKraken' LIMIT 1;
-- SourceTree
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c17a7280825a7e92f336ce45cf099e44', 'sourcetree', 'SourceTree', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('sourcetree', 'c17a7280825a7e92f336ce45cf099e44', 'SourceTree', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '88f99d6cdb71406108df489901b9c239', 'c17a7280825a7e92f336ce45cf099e44', id, 0, 1 FROM apps WHERE id = 'com.axosoft.GitKraken' OR slug = 'com.axosoft.GitKraken' LIMIT 1;
-- Postman
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('cde776268e85e47eea56d1fd674e8e3d', 'postman', 'Postman', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('postman', 'cde776268e85e47eea56d1fd674e8e3d', 'Postman', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd90e3f75994da2fd3a511e42c2707ef0', 'cde776268e85e47eea56d1fd674e8e3d', id, 1, 1 FROM apps WHERE id = 'com.getpostman.Postman' OR slug = 'com.getpostman.Postman' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd9d4729014967bef6b5727605a169a37', 'cde776268e85e47eea56d1fd674e8e3d', id, 0, 2 FROM apps WHERE id = 'com.usebruno.Bruno' OR slug = 'com.usebruno.Bruno' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c1c2be4c7de1629160b93cc0f8772305', 'cde776268e85e47eea56d1fd674e8e3d', id, 0, 3 FROM apps WHERE id = 'rest.insomnia.Insomnia' OR slug = 'rest.insomnia.Insomnia' LIMIT 1;
-- MySQL Workbench
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3f9b793bdb696b0cccff75bc33105b6c', 'mysql-workbench', 'MySQL Workbench', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mysqlworkbench', '3f9b793bdb696b0cccff75bc33105b6c', 'MySQL Workbench', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '90ef9b987fae11e57e119979ce661bb4', '3f9b793bdb696b0cccff75bc33105b6c', id, 0, 1 FROM apps WHERE id = 'it.fabiodistasio.AntaresSQL' OR slug = 'it.fabiodistasio.AntaresSQL' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6f390882d3b4b7119573d4e80cca2881', '3f9b793bdb696b0cccff75bc33105b6c', id, 0, 2 FROM apps WHERE id = 'io.dbeaver.DBeaverCommunity' OR slug = 'io.dbeaver.DBeaverCommunity' LIMIT 1;
-- DBeaver
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f05526d2bc82280b81d3213290e8a3e7', 'dbeaver', 'DBeaver', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('dbeaver', 'f05526d2bc82280b81d3213290e8a3e7', 'DBeaver', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cfb37b3eeccc9df28ea7102b3b207a7f', 'f05526d2bc82280b81d3213290e8a3e7', id, 1, 1 FROM apps WHERE id = 'io.dbeaver.DBeaverCommunity' OR slug = 'io.dbeaver.DBeaverCommunity' LIMIT 1;
-- Docker Desktop
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e1853d76b4888b06fe86ed37065f645a', 'docker-desktop', 'Docker Desktop', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('dockerdesktop', 'e1853d76b4888b06fe86ed37065f645a', 'Docker Desktop', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2789e4649c1a8c173e96cbe924bc11a8', 'e1853d76b4888b06fe86ed37065f645a', id, 0, 1 FROM apps WHERE id = 'io.podman_desktop.PodmanDesktop' OR slug = 'io.podman_desktop.PodmanDesktop' LIMIT 1;
-- Wireshark
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3bc8628728f06ff872b038c62bebba71', 'wireshark', 'Wireshark', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('wireshark', '3bc8628728f06ff872b038c62bebba71', 'Wireshark', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a49eb14cfbeac3873a06a69965092728', '3bc8628728f06ff872b038c62bebba71', id, 1, 1 FROM apps WHERE id = 'org.wireshark.Wireshark' OR slug = 'org.wireshark.Wireshark' LIMIT 1;
-- Vim
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('303208a54b48b2ad46303102bb41095f', 'vim', 'Vim', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('vim', '303208a54b48b2ad46303102bb41095f', 'Vim', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '204718c4474957e81f5a2102d6c3ba38', '303208a54b48b2ad46303102bb41095f', id, 1, 1 FROM apps WHERE id = 'org.vim.Vim' OR slug = 'org.vim.Vim' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8659001cae29780515b69b75c969c712', '303208a54b48b2ad46303102bb41095f', id, 0, 2 FROM apps WHERE id = 'io.neovim.nvim' OR slug = 'io.neovim.nvim' LIMIT 1;
-- Neovim
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('368cf2deb736819e68f44c331cb9cd01', 'neovim', 'Neovim', NULL, (SELECT id FROM categories WHERE slug = 'development'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('neovim', '368cf2deb736819e68f44c331cb9cd01', 'Neovim', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2a222a50723b792014d1393da4ec6b93', '368cf2deb736819e68f44c331cb9cd01', id, 1, 1 FROM apps WHERE id = 'io.neovim.nvim' OR slug = 'io.neovim.nvim' LIMIT 1;
-- WinRAR
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7bfe2ae6c7ed4714f8a9aada218d2b66', 'winrar', 'WinRAR', 'RARLAB', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('winrar', '7bfe2ae6c7ed4714f8a9aada218d2b66', 'WinRAR', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6f16a67938a40b091c2f50b7e6ba20d2', '7bfe2ae6c7ed4714f8a9aada218d2b66', id, 0, 1 FROM apps WHERE id = 'org.gnome.FileRoller' OR slug = 'org.gnome.FileRoller' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '12b8783d1b949e20a961b945ec6a10ce', '7bfe2ae6c7ed4714f8a9aada218d2b66', id, 0, 2 FROM apps WHERE id = 'io.github.peazip.PeaZip' OR slug = 'io.github.peazip.PeaZip' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e1249dafd661031c3a4d4a6cc0017098', '7bfe2ae6c7ed4714f8a9aada218d2b66', id, 0, 3 FROM apps WHERE id = 'org.kde.ark' OR slug = 'org.kde.ark' LIMIT 1;
-- 7-Zip
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4dc7048089d57c09c90320b6e64c28af', '7-zip', '7-Zip', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('7zip', '4dc7048089d57c09c90320b6e64c28af', '7-Zip', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('7z', '4dc7048089d57c09c90320b6e64c28af', '7z', 0);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a1c8e61042b9bdd49b16b7b7adf96631', '4dc7048089d57c09c90320b6e64c28af', id, 0, 1 FROM apps WHERE id = 'org.gnome.FileRoller' OR slug = 'org.gnome.FileRoller' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd23ab8dc6e3048337174946389e8c9a2', '4dc7048089d57c09c90320b6e64c28af', id, 0, 2 FROM apps WHERE id = 'io.github.peazip.PeaZip' OR slug = 'io.github.peazip.PeaZip' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '192dc188af943d511c337fe06cc20fbc', '4dc7048089d57c09c90320b6e64c28af', id, 0, 3 FROM apps WHERE id = 'org.kde.ark' OR slug = 'org.kde.ark' LIMIT 1;
-- CCleaner
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e95cecf868cf829e176277ae8e7d2bd9', 'ccleaner', 'CCleaner', 'Piriform', (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('ccleaner', 'e95cecf868cf829e176277ae8e7d2bd9', 'CCleaner', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '329bcdfe4dcd7a91d52d1a45703bf25c', 'e95cecf868cf829e176277ae8e7d2bd9', id, 0, 1 FROM apps WHERE id = 'org.bleachbit.BleachBit' OR slug = 'org.bleachbit.BleachBit' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f49b2af0ef14ecd7db33a04efd9ab671', 'e95cecf868cf829e176277ae8e7d2bd9', id, 0, 2 FROM apps WHERE id = 'com.github.qarmin.czkawka' OR slug = 'com.github.qarmin.czkawka' LIMIT 1;
-- Task Manager
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9d6a5ade934ec5d818e75d07007285c4', 'task-manager', 'Task Manager', 'Microsoft', (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('taskmanager', '9d6a5ade934ec5d818e75d07007285c4', 'Task Manager', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd26d0678a8ddd988f6a44087ba5d4e75', '9d6a5ade934ec5d818e75d07007285c4', id, 0, 1 FROM apps WHERE id = 'io.missioncenter.MissionCenter' OR slug = 'io.missioncenter.MissionCenter' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '821945bdd0904f77ba9ea9687509017e', '9d6a5ade934ec5d818e75d07007285c4', id, 0, 2 FROM apps WHERE id = 'io.github.hakandundar34coding.system-monitoring-center' OR slug = 'io.github.hakandundar34coding.system-monitoring-center' LIMIT 1;
-- File Explorer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('33013587f535865fa115a5d45dba827d', 'file-explorer', 'File Explorer', 'Microsoft', (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('fileexplorer', '33013587f535865fa115a5d45dba827d', 'File Explorer', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsexplorer', '33013587f535865fa115a5d45dba827d', 'Windows Explorer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '48afeea1c1d738dbb1fc2a1b2931f3d9', '33013587f535865fa115a5d45dba827d', id, 0, 1 FROM apps WHERE id = 'org.kde.dolphin' OR slug = 'org.kde.dolphin' LIMIT 1;
-- Finder
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ebeb673152a2cdc20f0f824e5e34edcd', 'finder', 'Finder', 'Apple', (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('finder', 'ebeb673152a2cdc20f0f824e5e34edcd', 'Finder', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fa2e49462c4b8fd9192d384a75febd57', 'ebeb673152a2cdc20f0f824e5e34edcd', id, 0, 1 FROM apps WHERE id = 'org.kde.dolphin' OR slug = 'org.kde.dolphin' LIMIT 1;
-- VirtualBox
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a00d216f4d16287a4d5d9aae97b422bb', 'virtualbox', 'VirtualBox', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('virtualbox', 'a00d216f4d16287a4d5d9aae97b422bb', 'VirtualBox', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3cb33ac3b51a0bde3e1bc693609c1a39', 'a00d216f4d16287a4d5d9aae97b422bb', id, 0, 1 FROM apps WHERE id = 'org.gnome.Boxes' OR slug = 'org.gnome.Boxes' LIMIT 1;
-- VMware
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2b94221e5bc1daf3a0251c78d93d13d2', 'vmware', 'VMware', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('vmware', '2b94221e5bc1daf3a0251c78d93d13d2', 'VMware', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e358543ae10bf1593de6b865904c2513', '2b94221e5bc1daf3a0251c78d93d13d2', id, 0, 1 FROM apps WHERE id = 'org.gnome.Boxes' OR slug = 'org.gnome.Boxes' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e8173d2abcbe839a396067bbe9c37586', '2b94221e5bc1daf3a0251c78d93d13d2', id, 0, 2 FROM apps WHERE id = 'org.virt_manager.virt-manager' OR slug = 'org.virt_manager.virt-manager' LIMIT 1;
-- Hyper-V
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ffd6be4f4acb121aa3dbdb0858d4c2d6', 'hyper-v', 'Hyper-V', 'Microsoft', (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('hyperv', 'ffd6be4f4acb121aa3dbdb0858d4c2d6', 'Hyper-V', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ee43df3bbfa04239094411c14b62bf00', 'ffd6be4f4acb121aa3dbdb0858d4c2d6', id, 0, 1 FROM apps WHERE id = 'org.gnome.Boxes' OR slug = 'org.gnome.Boxes' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5d934f3c6a32a2a6e1891c4df342dfce', 'ffd6be4f4acb121aa3dbdb0858d4c2d6', id, 0, 2 FROM apps WHERE id = 'org.virt_manager.virt-manager' OR slug = 'org.virt_manager.virt-manager' LIMIT 1;
-- Disk Cleanup
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('837de5337f3e58837eb129686bde69a1', 'disk-cleanup', 'Disk Cleanup', 'Microsoft', (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('diskcleanup', '837de5337f3e58837eb129686bde69a1', 'Disk Cleanup', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4f5acf83f61372482f73762bf08c7045', '837de5337f3e58837eb129686bde69a1', id, 0, 1 FROM apps WHERE id = 'org.bleachbit.BleachBit' OR slug = 'org.bleachbit.BleachBit' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8f08671fd0d58da2603e59ce5a6b708b', '837de5337f3e58837eb129686bde69a1', id, 0, 2 FROM apps WHERE id = 'com.github.qarmin.czkawka' OR slug = 'com.github.qarmin.czkawka' LIMIT 1;
-- CrystalDiskMark
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5cd48ebd6114c8d147ba6a4523b82c8c', 'crystaldiskmark', 'CrystalDiskMark', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('crystaldiskmark', '5cd48ebd6114c8d147ba6a4523b82c8c', 'CrystalDiskMark', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ebe0377446788291fc3bb5daeb59193a', '5cd48ebd6114c8d147ba6a4523b82c8c', id, 0, 1 FROM apps WHERE id = 'io.github.jonmagon.kdiskmark' OR slug = 'io.github.jonmagon.kdiskmark' LIMIT 1;
-- HWiNFO
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8fe3add6137d5e0c1af3b4ae11867d4f', 'hwinfo', 'HWiNFO', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('hwinfo', '8fe3add6137d5e0c1af3b4ae11867d4f', 'HWiNFO', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '625b7a305e79ed63c6b2e8ef418b4c55', '8fe3add6137d5e0c1af3b4ae11867d4f', id, 0, 1 FROM apps WHERE id = 'io.github.thetumultuousunicornofdarkness.cpu-x' OR slug = 'io.github.thetumultuousunicornofdarkness.cpu-x' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dcf967e69ca0deb97ced783cf1e56c82', '8fe3add6137d5e0c1af3b4ae11867d4f', id, 0, 2 FROM apps WHERE id = 'io.github.arunsivaramanneo.GPUViewer' OR slug = 'io.github.arunsivaramanneo.GPUViewer' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '662191c6b74f5dc9a0f7cfabf146fbbd', '8fe3add6137d5e0c1af3b4ae11867d4f', id, 0, 3 FROM apps WHERE id = 'org.linux_hardware.hw-probe' OR slug = 'org.linux_hardware.hw-probe' LIMIT 1;
-- CPU-Z
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('18a3cffa0fe2c2f5152780750fbb3e17', 'cpu-z', 'CPU-Z', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cpuz', '18a3cffa0fe2c2f5152780750fbb3e17', 'CPU-Z', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5a3220cd7adbf33c5574bbc6f92fc992', '18a3cffa0fe2c2f5152780750fbb3e17', id, 0, 1 FROM apps WHERE id = 'io.github.thetumultuousunicornofdarkness.cpu-x' OR slug = 'io.github.thetumultuousunicornofdarkness.cpu-x' LIMIT 1;
-- GPU-Z
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d8a346970e1e0d81f17f23948a571449', 'gpu-z', 'GPU-Z', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('gpuz', 'd8a346970e1e0d81f17f23948a571449', 'GPU-Z', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b9c679bebd880a14937d0d234e7480e5', 'd8a346970e1e0d81f17f23948a571449', id, 0, 1 FROM apps WHERE id = 'io.github.arunsivaramanneo.GPUViewer' OR slug = 'io.github.arunsivaramanneo.GPUViewer' LIMIT 1;
-- Rufus
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2ed2ad535db349a2210fe312bb7224c1', 'rufus', 'Rufus', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('rufus', '2ed2ad535db349a2210fe312bb7224c1', 'Rufus', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e70b173d18787da632a254067646bda2', '2ed2ad535db349a2210fe312bb7224c1', id, 0, 1 FROM apps WHERE id = 'org.fedoraproject.MediaWriter' OR slug = 'org.fedoraproject.MediaWriter' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fe20dcc728c07b672fcc62220aeb453d', '2ed2ad535db349a2210fe312bb7224c1', id, 0, 2 FROM apps WHERE id = 'com.system76.Popsicle' OR slug = 'com.system76.Popsicle' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f04b982a519c382ca2aeca538c74cb69', '2ed2ad535db349a2210fe312bb7224c1', id, 0, 3 FROM apps WHERE id = 'org.raspberrypi.rpi-imager' OR slug = 'org.raspberrypi.rpi-imager' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '88f46bf57a6663b0845f994bb12410d8', '2ed2ad535db349a2210fe312bb7224c1', id, 0, 4 FROM apps WHERE id = 'org.kde.isoimagewriter' OR slug = 'org.kde.isoimagewriter' LIMIT 1;
-- Etcher
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('b7667e935afb259918905494bc6c5da7', 'etcher', 'Etcher', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('etcher', 'b7667e935afb259918905494bc6c5da7', 'Etcher', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '03070020025dc129780e6ca964e8eaab', 'b7667e935afb259918905494bc6c5da7', id, 0, 1 FROM apps WHERE id = 'org.fedoraproject.MediaWriter' OR slug = 'org.fedoraproject.MediaWriter' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0876c5d5ccafb95bc7512b61b3292a20', 'b7667e935afb259918905494bc6c5da7', id, 0, 2 FROM apps WHERE id = 'com.system76.Popsicle' OR slug = 'com.system76.Popsicle' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '56b7a5fd473adb8bf7e141b42a42101b', 'b7667e935afb259918905494bc6c5da7', id, 0, 3 FROM apps WHERE id = 'org.raspberrypi.rpi-imager' OR slug = 'org.raspberrypi.rpi-imager' LIMIT 1;
-- PowerISO
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5d9e5bc6b5202de397d6e9bff0af8194', 'poweriso', 'PowerISO', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('poweriso', '5d9e5bc6b5202de397d6e9bff0af8194', 'PowerISO', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8d63b6ed0a30a9bead18926a2376a7cb', '5d9e5bc6b5202de397d6e9bff0af8194', id, 1, 1 FROM apps WHERE id = 'com.poweriso.PowerISO' OR slug = 'com.poweriso.PowerISO' LIMIT 1;
-- MSI Afterburner
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('3859d1071c524af9b93eec7af9afb5a0', 'msi-afterburner', 'MSI Afterburner', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('msiafterburner', '3859d1071c524af9b93eec7af9afb5a0', 'MSI Afterburner', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '85cfdfbf3b9e23fc29bbc04335c4b34b', '3859d1071c524af9b93eec7af9afb5a0', id, 0, 1 FROM apps WHERE id = 'io.github.ilya_zlobintsev.LACT' OR slug = 'io.github.ilya_zlobintsev.LACT' LIMIT 1;
-- FurMark
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('da2c8a8efc1358534f0e64b616c75a51', 'furmark', 'FurMark', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('furmark', 'da2c8a8efc1358534f0e64b616c75a51', 'FurMark', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '94a9f287b15b8750b8ec886d00498d0f', 'da2c8a8efc1358534f0e64b616c75a51', id, 1, 1 FROM apps WHERE id = 'com.geeks3d.furmark' OR slug = 'com.geeks3d.furmark' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '42b2ce96368bba2b2d3d981901fc83a5', 'da2c8a8efc1358534f0e64b616c75a51', id, 0, 2 FROM apps WHERE id = 'com.geekbench.Geekbench6' OR slug = 'com.geekbench.Geekbench6' LIMIT 1;
-- SpeedFan
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7b4e739d8171f656f1cf16df434d7d74', 'speedfan', 'SpeedFan', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('speedfan', '7b4e739d8171f656f1cf16df434d7d74', 'SpeedFan', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e3928b65c318f8cfd77be89dac6653bb', '7b4e739d8171f656f1cf16df434d7d74', id, 0, 1 FROM apps WHERE id = 'io.github.ilya_zlobintsev.LACT' OR slug = 'io.github.ilya_zlobintsev.LACT' LIMIT 1;
-- TreeSize
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e40b1967f0d895b2140eec48a35de67f', 'treesize', 'TreeSize', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('treesize', 'e40b1967f0d895b2140eec48a35de67f', 'TreeSize', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '776b489ead750bc73ac97201d354fd04', 'e40b1967f0d895b2140eec48a35de67f', id, 0, 1 FROM apps WHERE id = 'org.gnome.baobab' OR slug = 'org.gnome.baobab' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8806ec2c9ee1b795d8b7495b803e67f0', 'e40b1967f0d895b2140eec48a35de67f', id, 0, 2 FROM apps WHERE id = 'org.kde.kdf' OR slug = 'org.kde.kdf' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '32fa400c85539f6314d876e06abde986', 'e40b1967f0d895b2140eec48a35de67f', id, 0, 3 FROM apps WHERE id = 'io.github.shundhammer.qdirstat' OR slug = 'io.github.shundhammer.qdirstat' LIMIT 1;
-- WinDirStat
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6fd9ed0e92e8d7fe5904d4797767e0c7', 'windirstat', 'WinDirStat', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windirstat', '6fd9ed0e92e8d7fe5904d4797767e0c7', 'WinDirStat', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e662f36bc948149e61c112154c2dbbc7', '6fd9ed0e92e8d7fe5904d4797767e0c7', id, 0, 1 FROM apps WHERE id = 'org.gnome.baobab' OR slug = 'org.gnome.baobab' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '673d4b6cd597ea780634356ba7a1690c', '6fd9ed0e92e8d7fe5904d4797767e0c7', id, 0, 2 FROM apps WHERE id = 'io.github.shundhammer.qdirstat' OR slug = 'io.github.shundhammer.qdirstat' LIMIT 1;
-- LastPass
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f008cdbdde6ca694c412c81db1f8cc85', 'lastpass', 'LastPass', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('lastpass', 'f008cdbdde6ca694c412c81db1f8cc85', 'LastPass', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '65ec2c9c63214dfec0f4ceaa4cc25f09', 'f008cdbdde6ca694c412c81db1f8cc85', id, 0, 1 FROM apps WHERE id = 'org.keepassxc.KeePassXC' OR slug = 'org.keepassxc.KeePassXC' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e4ed6eb8e3c1f2c55605b7ea62de0f90', 'f008cdbdde6ca694c412c81db1f8cc85', id, 0, 2 FROM apps WHERE id = 'com.bitwarden.desktop' OR slug = 'com.bitwarden.desktop' LIMIT 1;
-- 1Password
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ab98e708c304f6d4cd4d0b4a92efd70f', '1password', '1Password', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('1password', 'ab98e708c304f6d4cd4d0b4a92efd70f', '1Password', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3dcce74491344d42b88420507b0f6d94', 'ab98e708c304f6d4cd4d0b4a92efd70f', id, 1, 1 FROM apps WHERE id = 'com.onepassword.OnePassword' OR slug = 'com.onepassword.OnePassword' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd5f81a4cef114d98ce879fc6f416e545', 'ab98e708c304f6d4cd4d0b4a92efd70f', id, 0, 2 FROM apps WHERE id = 'org.keepassxc.KeePassXC' OR slug = 'org.keepassxc.KeePassXC' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd9f47fd989ef3c61e563ee471e804292', 'ab98e708c304f6d4cd4d0b4a92efd70f', id, 0, 3 FROM apps WHERE id = 'com.bitwarden.desktop' OR slug = 'com.bitwarden.desktop' LIMIT 1;
-- Bitwarden
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4fa1adf8701498d6465104ae3691b3a7', 'bitwarden', 'Bitwarden', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('bitwarden', '4fa1adf8701498d6465104ae3691b3a7', 'Bitwarden', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9483f765cd57535b3df0d522b4f3e9f6', '4fa1adf8701498d6465104ae3691b3a7', id, 1, 1 FROM apps WHERE id = 'com.bitwarden.desktop' OR slug = 'com.bitwarden.desktop' LIMIT 1;
-- KeePass
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('0cf91c526683628fb598761322b0e5c1', 'keepass', 'KeePass', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('keepass', '0cf91c526683628fb598761322b0e5c1', 'KeePass', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6c3965b83576deed74c48bdb20e86f8d', '0cf91c526683628fb598761322b0e5c1', id, 0, 1 FROM apps WHERE id = 'org.keepassxc.KeePassXC' OR slug = 'org.keepassxc.KeePassXC' LIMIT 1;
-- Norton
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6be2abbd189c6e8b9566622e118c792e', 'norton', 'Norton', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('norton', '6be2abbd189c6e8b9566622e118c792e', 'Norton', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3ef9e3ad4baeaee5dded8151618ec569', '6be2abbd189c6e8b9566622e118c792e', id, 0, 1 FROM apps WHERE id = 'com.gitlab.davem.ClamTk' OR slug = 'com.gitlab.davem.ClamTk' LIMIT 1;
-- Avast
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4e96f9ba41ddbe6ef26586e77c3f3430', 'avast', 'Avast', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('avast', '4e96f9ba41ddbe6ef26586e77c3f3430', 'Avast', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a3426077b033e6db7a737fe1fba5299b', '4e96f9ba41ddbe6ef26586e77c3f3430', id, 0, 1 FROM apps WHERE id = 'com.gitlab.davem.ClamTk' OR slug = 'com.gitlab.davem.ClamTk' LIMIT 1;
-- Windows Defender
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('0f4013e918e0ea4c2b0aef02e6220e50', 'windows-defender', 'Windows Defender', 'Microsoft', (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsdefender', '0f4013e918e0ea4c2b0aef02e6220e50', 'Windows Defender', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8291d95080e439406f7d7f66b615a356', '0f4013e918e0ea4c2b0aef02e6220e50', id, 0, 1 FROM apps WHERE id = 'com.gitlab.davem.ClamTk' OR slug = 'com.gitlab.davem.ClamTk' LIMIT 1;
-- VeraCrypt
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ec09e2715cc20f078c3803bf025bcd3a', 'veracrypt', 'VeraCrypt', NULL, (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('veracrypt', 'ec09e2715cc20f078c3803bf025bcd3a', 'VeraCrypt', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '712eea9f7a62fa423e487f830606cae0', 'ec09e2715cc20f078c3803bf025bcd3a', id, 0, 1 FROM apps WHERE id = 'org.cryptomator.Cryptomator' OR slug = 'org.cryptomator.Cryptomator' LIMIT 1;
-- Google Authenticator
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5e5715d07d015fc7ec0207f39f191898', 'google-authenticator', 'Google Authenticator', 'Google', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('googleauthenticator', '5e5715d07d015fc7ec0207f39f191898', 'Google Authenticator', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd2c8f53f861573917d7cdcc26ff6ec3b', '5e5715d07d015fc7ec0207f39f191898', id, 0, 1 FROM apps WHERE id = 'com.belmoussaoui.Authenticator' OR slug = 'com.belmoussaoui.Authenticator' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bfc92520a4f01909ae15868062c683cd', '5e5715d07d015fc7ec0207f39f191898', id, 0, 2 FROM apps WHERE id = 'com.yubico.yubioath' OR slug = 'com.yubico.yubioath' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2664d1c2a2ffe4c1d3c966ead26ad1af', '5e5715d07d015fc7ec0207f39f191898', id, 0, 3 FROM apps WHERE id = 'io.ente.auth' OR slug = 'io.ente.auth' LIMIT 1;
-- Authy
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('edc1d949d8c407dca105fbf0c21b8492', 'authy', 'Authy', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('authy', 'edc1d949d8c407dca105fbf0c21b8492', 'Authy', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fface8cc5d76a21ebb6aa2f199781dd4', 'edc1d949d8c407dca105fbf0c21b8492', id, 0, 1 FROM apps WHERE id = 'com.belmoussaoui.Authenticator' OR slug = 'com.belmoussaoui.Authenticator' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5024c4c66120d1f79addcc8e1960ba76', 'edc1d949d8c407dca105fbf0c21b8492', id, 0, 2 FROM apps WHERE id = 'io.ente.auth' OR slug = 'io.ente.auth' LIMIT 1;
-- NordVPN
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('e8b2b458b150471347a3bfc1ab5189d7', 'nordvpn', 'NordVPN', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('nordvpn', 'e8b2b458b150471347a3bfc1ab5189d7', 'NordVPN', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd5d53a359cc946ddf1f165a4537b5bae', 'e8b2b458b150471347a3bfc1ab5189d7', id, 0, 1 FROM apps WHERE id = 'com.protonvpn.www' OR slug = 'com.protonvpn.www' LIMIT 1;
-- ExpressVPN
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('53ff246bd974899049107d56fd5159fe', 'expressvpn', 'ExpressVPN', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('expressvpn', '53ff246bd974899049107d56fd5159fe', 'ExpressVPN', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a55c6596ab641c0f05e887b8ebee8966', '53ff246bd974899049107d56fd5159fe', id, 0, 1 FROM apps WHERE id = 'com.protonvpn.www' OR slug = 'com.protonvpn.www' LIMIT 1;
-- Surfshark
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('dbdfc9bd2d10c64e3758902bfc657f0c', 'surfshark', 'Surfshark', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('surfshark', 'dbdfc9bd2d10c64e3758902bfc657f0c', 'Surfshark', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '510319ff7c223523262b1070dc678c9c', 'dbdfc9bd2d10c64e3758902bfc657f0c', id, 1, 1 FROM apps WHERE id = 'com.surfshark.Surfshark' OR slug = 'com.surfshark.Surfshark' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6f9db625ffe1790ad9fee2b5e1683aff', 'dbdfc9bd2d10c64e3758902bfc657f0c', id, 0, 2 FROM apps WHERE id = 'com.protonvpn.www' OR slug = 'com.protonvpn.www' LIMIT 1;
-- Mozilla VPN
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('0855634adbb1e2711dc02bcb064258df', 'mozilla-vpn', 'Mozilla VPN', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mozillavpn', '0855634adbb1e2711dc02bcb064258df', 'Mozilla VPN', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '19032dce1c44824300ae2ce10638db01', '0855634adbb1e2711dc02bcb064258df', id, 1, 1 FROM apps WHERE id = 'org.mozilla.vpn' OR slug = 'org.mozilla.vpn' LIMIT 1;
-- Steam
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2916e3f826233e9f0ebff350e72244d6', 'steam', 'Steam', 'Valve', (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('steam', '2916e3f826233e9f0ebff350e72244d6', 'Steam', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd398a9822119031140c257ae471ceec9', '2916e3f826233e9f0ebff350e72244d6', id, 1, 1 FROM apps WHERE id = 'com.valvesoftware.Steam' OR slug = 'com.valvesoftware.Steam' LIMIT 1;
-- Epic Games Launcher
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('dcb61c8085d3010854c14ad598b2c09a', 'epic-games-launcher', 'Epic Games Launcher', NULL, (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('epicgameslauncher', 'dcb61c8085d3010854c14ad598b2c09a', 'Epic Games Launcher', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '675a2e3eb828f47714acd538bbb206ea', 'dcb61c8085d3010854c14ad598b2c09a', id, 0, 1 FROM apps WHERE id = 'com.heroicgameslauncher.hgl' OR slug = 'com.heroicgameslauncher.hgl' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '27d5f60e605595a44613382ef1210cea', 'dcb61c8085d3010854c14ad598b2c09a', id, 0, 2 FROM apps WHERE id = 'net.lutris.Lutris' OR slug = 'net.lutris.Lutris' LIMIT 1;
-- GOG Galaxy
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4975efbd4d0e46877c037fe176a30cdf', 'gog-galaxy', 'GOG Galaxy', NULL, (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('goggalaxy', '4975efbd4d0e46877c037fe176a30cdf', 'GOG Galaxy', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '37cf1d2b82c251aef22268701c9e6d5a', '4975efbd4d0e46877c037fe176a30cdf', id, 0, 1 FROM apps WHERE id = 'com.heroicgameslauncher.hgl' OR slug = 'com.heroicgameslauncher.hgl' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '01bf04819becfd65a76a86836a089835', '4975efbd4d0e46877c037fe176a30cdf', id, 0, 2 FROM apps WHERE id = 'net.lutris.Lutris' OR slug = 'net.lutris.Lutris' LIMIT 1;
-- GeForce NOW
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('bd2d1d26b8453922d70cc40b2b3ff526', 'geforce-now', 'GeForce NOW', NULL, (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('geforcenow', 'bd2d1d26b8453922d70cc40b2b3ff526', 'GeForce NOW', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b2b0171c3dec333bf5c16678266b7979', 'bd2d1d26b8453922d70cc40b2b3ff526', id, 0, 1 FROM apps WHERE id = 'io.github.hmlendea.geforcenow-electron' OR slug = 'io.github.hmlendea.geforcenow-electron' LIMIT 1;
-- Xbox Cloud Gaming
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5ac853fe4d8fd0ebde10766f264c828f', 'xbox-cloud-gaming', 'Xbox Cloud Gaming', 'Microsoft', (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('xboxcloudgaming', '5ac853fe4d8fd0ebde10766f264c828f', 'Xbox Cloud Gaming', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd8689e4fa80357a61e1d3b0f568b35a5', '5ac853fe4d8fd0ebde10766f264c828f', id, 0, 1 FROM apps WHERE id = 'io.github.mandruis7.xbox-cloud-gaming-electron' OR slug = 'io.github.mandruis7.xbox-cloud-gaming-electron' LIMIT 1;
-- RetroArch
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('f084783a21e8edeb5d83a96a7ef926d1', 'retroarch', 'RetroArch', NULL, (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('retroarch', 'f084783a21e8edeb5d83a96a7ef926d1', 'RetroArch', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '40e93f71c1f8d1b27487db1c9c3b6cae', 'f084783a21e8edeb5d83a96a7ef926d1', id, 1, 1 FROM apps WHERE id = 'org.libretro.RetroArch' OR slug = 'org.libretro.RetroArch' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1071deb46b1dfb2f0d6442c2370770ed', 'f084783a21e8edeb5d83a96a7ef926d1', id, 0, 2 FROM apps WHERE id = 'net.retrodeck.retrodeck' OR slug = 'net.retrodeck.retrodeck' LIMIT 1;
-- Joy2Key
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('a2aff02cfe7a451fe685ebb2d2017aba', 'joy2key', 'Joy2Key', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('joy2key', 'a2aff02cfe7a451fe685ebb2d2017aba', 'Joy2Key', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cc89bde713367b84823acf2733473d77', 'a2aff02cfe7a451fe685ebb2d2017aba', id, 0, 1 FROM apps WHERE id = 'io.github.antimicrox.antimicrox' OR slug = 'io.github.antimicrox.antimicrox' LIMIT 1;
-- DS4Windows
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c4fa1648aac7971f61b33b03c678cf1f', 'ds4windows', 'DS4Windows', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('ds4windows', 'c4fa1648aac7971f61b33b03c678cf1f', 'DS4Windows', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3c812d8e9a3dfe3031411b8adb96247e', 'c4fa1648aac7971f61b33b03c678cf1f', id, 0, 1 FROM apps WHERE id = 'io.github.antimicrox.antimicrox' OR slug = 'io.github.antimicrox.antimicrox' LIMIT 1;
-- Moonlight
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('0bf7b44a53fd0df8f1a0afecbb46dad7', 'moonlight', 'Moonlight', NULL, (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('moonlight', '0bf7b44a53fd0df8f1a0afecbb46dad7', 'Moonlight', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ae8aa2d84bcec173222e9194d30430c8', '0bf7b44a53fd0df8f1a0afecbb46dad7', id, 1, 1 FROM apps WHERE id = 'com.moonlight_stream.Moonlight' OR slug = 'com.moonlight_stream.Moonlight' LIMIT 1;
-- Minecraft Launcher
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('af057c1a74446a8740c29fce7252cf50', 'minecraft-launcher', 'Minecraft Launcher', NULL, (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('minecraftlauncher', 'af057c1a74446a8740c29fce7252cf50', 'Minecraft Launcher', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c49b35f7c5ea58ea97ad11554edb3bf1', 'af057c1a74446a8740c29fce7252cf50', id, 0, 1 FROM apps WHERE id = 'org.prismlauncher.PrismLauncher' OR slug = 'org.prismlauncher.PrismLauncher' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ea03d6ffa1bfd42d85caa9e5f4295f4a', 'af057c1a74446a8740c29fce7252cf50', id, 1, 2 FROM apps WHERE id = 'com.mojang.Minecraft' OR slug = 'com.mojang.Minecraft' LIMIT 1;
-- itch.io
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('9d88b104149fc8ace90f54742becf6db', 'itch-io', 'itch.io', NULL, (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('itchio', '9d88b104149fc8ace90f54742becf6db', 'itch.io', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7e83f47f2005d3bcd66e34be3576e11d', '9d88b104149fc8ace90f54742becf6db', id, 0, 1 FROM apps WHERE id = 'io.itch.itch' OR slug = 'io.itch.itch' LIMIT 1;
-- Wine
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('29253130be9c3cc0d6323a5c0c581e73', 'wine', 'Wine', NULL, (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('wine', '29253130be9c3cc0d6323a5c0c581e73', 'Wine', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '28ad3ef668f5fb26705fa2012868aa90', '29253130be9c3cc0d6323a5c0c581e73', id, 1, 1 FROM apps WHERE id = 'org.winehq.Wine' OR slug = 'org.winehq.Wine' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd117b5acfde4b3131c16b3fd1eac47d5', '29253130be9c3cc0d6323a5c0c581e73', id, 0, 2 FROM apps WHERE id = 'net.lutris.Lutris' OR slug = 'net.lutris.Lutris' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6dd5fa642fcdeabd6aad8d43d1b80fb8', '29253130be9c3cc0d6323a5c0c581e73', id, 0, 3 FROM apps WHERE id = 'com.usebottles.bottles' OR slug = 'com.usebottles.bottles' LIMIT 1;
-- PlayOnLinux
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('cf102970ae4b7c7ad375c86a1df56a03', 'playonlinux', 'PlayOnLinux', NULL, (SELECT id FROM categories WHERE slug = 'game'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('playonlinux', 'cf102970ae4b7c7ad375c86a1df56a03', 'PlayOnLinux', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '550b8bc6170a11ed0bcc2abe2bbf4cbb', 'cf102970ae4b7c7ad375c86a1df56a03', id, 1, 1 FROM apps WHERE id = 'com.playonlinux.PlayOnLinux4' OR slug = 'com.playonlinux.PlayOnLinux4' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5338c5376c332ce54340d0ab123f7b8c', 'cf102970ae4b7c7ad375c86a1df56a03', id, 0, 2 FROM apps WHERE id = 'com.usebottles.bottles' OR slug = 'com.usebottles.bottles' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6eafbe1ee92708acaef9204c7731265d', 'cf102970ae4b7c7ad375c86a1df56a03', id, 0, 3 FROM apps WHERE id = 'net.lutris.Lutris' OR slug = 'net.lutris.Lutris' LIMIT 1;
-- Dropbox
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('865e6a15a50e4ef28f9f03b0018fa350', 'dropbox', 'Dropbox', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('dropbox', '865e6a15a50e4ef28f9f03b0018fa350', 'Dropbox', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '67b7123b5e15c8f9e91f84cac0499a93', '865e6a15a50e4ef28f9f03b0018fa350', id, 1, 1 FROM apps WHERE id = 'com.dropbox.Client' OR slug = 'com.dropbox.Client' LIMIT 1;
-- Google Drive
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('72712748a8b51b3c850b8f1a6c08b7a1', 'google-drive', 'Google Drive', 'Google', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('googledrive', '72712748a8b51b3c850b8f1a6c08b7a1', 'Google Drive', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7baabcf1dbf3a14637f45ca4b99c582e', '72712748a8b51b3c850b8f1a6c08b7a1', id, 0, 1 FROM apps WHERE id = 'com.nextcloud.desktopclient.nextcloud' OR slug = 'com.nextcloud.desktopclient.nextcloud' LIMIT 1;
-- OneDrive
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2c9f6053da7ccd3172c0adda7bded3ec', 'onedrive', 'OneDrive', 'Microsoft', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('onedrive', '2c9f6053da7ccd3172c0adda7bded3ec', 'OneDrive', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0f5ab047e138a9bdba1b873d925f32d4', '2c9f6053da7ccd3172c0adda7bded3ec', id, 0, 1 FROM apps WHERE id = 'com.nextcloud.desktopclient.nextcloud' OR slug = 'com.nextcloud.desktopclient.nextcloud' LIMIT 1;
-- iCloud
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('800bd32667f87b17662ff2045b9297b6', 'icloud', 'iCloud', 'Apple', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('icloud', '800bd32667f87b17662ff2045b9297b6', 'iCloud', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3938ddd6ba18ed8c89de4f4a3a1f6c1b', '800bd32667f87b17662ff2045b9297b6', id, 0, 1 FROM apps WHERE id = 'com.nextcloud.desktopclient.nextcloud' OR slug = 'com.nextcloud.desktopclient.nextcloud' LIMIT 1;
-- Acronis
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d908b74e5f435300fa335c01550960bb', 'acronis', 'Acronis', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('acronis', 'd908b74e5f435300fa335c01550960bb', 'Acronis', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c747873bab621a999659e17dd24817ee', 'd908b74e5f435300fa335c01550960bb', id, 0, 1 FROM apps WHERE id = 'com.borgbase.Vorta' OR slug = 'com.borgbase.Vorta' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a938a528c9a245a895ec96eeeea0e606', 'd908b74e5f435300fa335c01550960bb', id, 0, 2 FROM apps WHERE id = 'org.gnome.DejaDup' OR slug = 'org.gnome.DejaDup' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '29ccdbd91faa1b7a7624d8622d82586f', 'd908b74e5f435300fa335c01550960bb', id, 0, 3 FROM apps WHERE id = 'org.gnome.World.PikaBackup' OR slug = 'org.gnome.World.PikaBackup' LIMIT 1;
-- Windows Backup
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('0c935feb74bbcfe13ab3524a4671c0ba', 'windows-backup', 'Windows Backup', 'Microsoft', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsbackup', '0c935feb74bbcfe13ab3524a4671c0ba', 'Windows Backup', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0dd8650bc8373859876c7e0c5c5cf6fd', '0c935feb74bbcfe13ab3524a4671c0ba', id, 0, 1 FROM apps WHERE id = 'com.borgbase.Vorta' OR slug = 'com.borgbase.Vorta' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ffe4b5e4c057ba7f3717ba7f3968d503', '0c935feb74bbcfe13ab3524a4671c0ba', id, 0, 2 FROM apps WHERE id = 'org.gnome.DejaDup' OR slug = 'org.gnome.DejaDup' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '13710293e5dcdc2d9503299eb86ad3bf', '0c935feb74bbcfe13ab3524a4671c0ba', id, 0, 3 FROM apps WHERE id = 'org.gnome.World.PikaBackup' OR slug = 'org.gnome.World.PikaBackup' LIMIT 1;
-- Time Machine
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('cb8b704da62947582e9a8d5cbf030830', 'time-machine', 'Time Machine', 'Apple', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('timemachine', 'cb8b704da62947582e9a8d5cbf030830', 'Time Machine', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a2d99294e8e8f2a344f9117fd377b7b2', 'cb8b704da62947582e9a8d5cbf030830', id, 0, 1 FROM apps WHERE id = 'com.borgbase.Vorta' OR slug = 'com.borgbase.Vorta' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b4145b0fbcdf433e207639763377e180', 'cb8b704da62947582e9a8d5cbf030830', id, 0, 2 FROM apps WHERE id = 'org.gnome.DejaDup' OR slug = 'org.gnome.DejaDup' LIMIT 1;
-- FreeFileSync
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c949ac86d3291b48264136badfeb929a', 'freefilesync', 'FreeFileSync', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('freefilesync', 'c949ac86d3291b48264136badfeb929a', 'FreeFileSync', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4970fb7f9876dce4bd557de59a7a3139', 'c949ac86d3291b48264136badfeb929a', id, 1, 1 FROM apps WHERE id = 'org.freefilesync.FreeFileSync' OR slug = 'org.freefilesync.FreeFileSync' LIMIT 1;
-- AirDrop
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('460f64b50c84b8ea828ef3d5592d6dbb', 'airdrop', 'AirDrop', 'Apple', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('airdrop', '460f64b50c84b8ea828ef3d5592d6dbb', 'AirDrop', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4acd78a5842962f052a1227f3e14e9ba', '460f64b50c84b8ea828ef3d5592d6dbb', id, 0, 1 FROM apps WHERE id = 'org.localsend.localsend_app' OR slug = 'org.localsend.localsend_app' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '713853504514cf579fc6315151039c7c', '460f64b50c84b8ea828ef3d5592d6dbb', id, 0, 2 FROM apps WHERE id = 'org.x.Warpinator' OR slug = 'org.x.Warpinator' LIMIT 1;
-- Nearby Share
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ef8aae94a0683931e690aaea635e4e70', 'nearby-share', 'Nearby Share', 'Google', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('nearbyshare', 'ef8aae94a0683931e690aaea635e4e70', 'Nearby Share', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0b016c020491e714987458e1d4e67566', 'ef8aae94a0683931e690aaea635e4e70', id, 0, 1 FROM apps WHERE id = 'org.localsend.localsend_app' OR slug = 'org.localsend.localsend_app' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8e54868c833ee7821689b86130f67faa', 'ef8aae94a0683931e690aaea635e4e70', id, 0, 2 FROM apps WHERE id = 'org.x.Warpinator' OR slug = 'org.x.Warpinator' LIMIT 1;
-- SHAREit
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('35f13b40121a3ca506b290c46ea52ff6', 'shareit', 'SHAREit', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('shareit', '35f13b40121a3ca506b290c46ea52ff6', 'SHAREit', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9d2b3bb7f99aafc516c7a81104dc0919', '35f13b40121a3ca506b290c46ea52ff6', id, 0, 1 FROM apps WHERE id = 'org.localsend.localsend_app' OR slug = 'org.localsend.localsend_app' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8aa274fcd3046c7c50429a841d6e63c6', '35f13b40121a3ca506b290c46ea52ff6', id, 0, 2 FROM apps WHERE id = 'org.x.Warpinator' OR slug = 'org.x.Warpinator' LIMIT 1;
-- Ditto
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6ce64490392cf944881b60efc533ad5a', 'ditto', 'Ditto', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('ditto', '6ce64490392cf944881b60efc533ad5a', 'Ditto', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1bd5b4b840001591719ca9a83a6728c2', '6ce64490392cf944881b60efc533ad5a', id, 0, 1 FROM apps WHERE id = 'com.github.hluk.copyq' OR slug = 'com.github.hluk.copyq' LIMIT 1;
-- Calculator
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('c886660ef55625528638c65a83882832', 'calculator', 'Calculator', 'Microsoft', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('calculator', 'c886660ef55625528638c65a83882832', 'Calculator', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cc1e439484eba92e2b638e3fea4e9b76', 'c886660ef55625528638c65a83882832', id, 0, 1 FROM apps WHERE id = 'org.gnome.Calculator' OR slug = 'org.gnome.Calculator' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1d02b486d52cb933386c12951189bbe8', 'c886660ef55625528638c65a83882832', id, 0, 2 FROM apps WHERE id = 'org.kde.kcalc' OR slug = 'org.kde.kcalc' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b12e3582ff8c7ae1fc376a6085c44b0f', 'c886660ef55625528638c65a83882832', id, 0, 3 FROM apps WHERE id = 'io.github.Qalculate' OR slug = 'io.github.Qalculate' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5adf5aa863acb82603764dda7084c345', 'c886660ef55625528638c65a83882832', id, 0, 4 FROM apps WHERE id = 'io.github.Qalculate.qalculate-qt' OR slug = 'io.github.Qalculate.qalculate-qt' LIMIT 1;
-- Wallpaper Engine
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('75a43959740f034fa8eccdfd46a81674', 'wallpaper-engine', 'Wallpaper Engine', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('wallpaperengine', '75a43959740f034fa8eccdfd46a81674', 'Wallpaper Engine', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bf35084b9788b843eb1f9551453aa7c4', '75a43959740f034fa8eccdfd46a81674', id, 0, 1 FROM apps WHERE id = 'io.github.jeffshee.Hidamari' OR slug = 'io.github.jeffshee.Hidamari' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0dee4ca237eb6aa97a3c897424abc940', '75a43959740f034fa8eccdfd46a81674', id, 0, 2 FROM apps WHERE id = 'org.gabmus.hydrapaper' OR slug = 'org.gabmus.hydrapaper' LIMIT 1;
-- Everything
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7f51974561b81873804927a73fadb172', 'everything', 'Everything', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('everything', '7f51974561b81873804927a73fadb172', 'Everything', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('searcheverything', '7f51974561b81873804927a73fadb172', 'Search Everything', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b37e15168f81636a0e65e7b251d5d08e', '7f51974561b81873804927a73fadb172', id, 0, 1 FROM apps WHERE id = 'io.github.cboxdoerfer.FSearch' OR slug = 'io.github.cboxdoerfer.FSearch' LIMIT 1;
-- YouTube Downloader
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('364e7bf199d67c787f22612bf9ea0cee', 'youtube-downloader', 'YouTube Downloader', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('youtubedownloader', '364e7bf199d67c787f22612bf9ea0cee', 'YouTube Downloader', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '399596fb0783d559a4a1daf3b262d25f', '364e7bf199d67c787f22612bf9ea0cee', id, 0, 1 FROM apps WHERE id = 'com.warlordsoftwares.youtube-downloader-4ktube' OR slug = 'com.warlordsoftwares.youtube-downloader-4ktube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8d5c441a7e7c87e6502f5025fc30c2a3', '364e7bf199d67c787f22612bf9ea0cee', id, 0, 2 FROM apps WHERE id = 'io.github.prateekmedia.pstube' OR slug = 'io.github.prateekmedia.pstube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5a03ca9656c740288d6e7317214db665', '364e7bf199d67c787f22612bf9ea0cee', id, 0, 3 FROM apps WHERE id = 'org.nickvision.tubeconverter' OR slug = 'org.nickvision.tubeconverter' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0e4ca7ea6f38542993b8921fd5dfccf1', '364e7bf199d67c787f22612bf9ea0cee', id, 0, 4 FROM apps WHERE id = 'com.ktechpit.ultimate-media-downloader' OR slug = 'com.ktechpit.ultimate-media-downloader' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '929a12f12b18e3bce6f26f58889d86ce', '364e7bf199d67c787f22612bf9ea0cee', id, 0, 5 FROM apps WHERE id = 'io.github.aandrew_me.ytdn' OR slug = 'io.github.aandrew_me.ytdn' LIMIT 1;
-- 4K Video Downloader
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('655937e2249cbc236f4e3e75f0257069', '4k-video-downloader', '4K Video Downloader', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('4kvideodownloader', '655937e2249cbc236f4e3e75f0257069', '4K Video Downloader', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a4aead64fd55e35815f5371e918a7a3a', '655937e2249cbc236f4e3e75f0257069', id, 0, 1 FROM apps WHERE id = 'com.warlordsoftwares.youtube-downloader-4ktube' OR slug = 'com.warlordsoftwares.youtube-downloader-4ktube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8a5d13e7454f068e3b077917449072ac', '655937e2249cbc236f4e3e75f0257069', id, 0, 2 FROM apps WHERE id = 'io.github.prateekmedia.pstube' OR slug = 'io.github.prateekmedia.pstube' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ddf6f4f4a71bbb9aaa5cb71d1da3573b', '655937e2249cbc236f4e3e75f0257069', id, 0, 3 FROM apps WHERE id = 'org.nickvision.tubeconverter' OR slug = 'org.nickvision.tubeconverter' LIMIT 1;
-- ChatGPT
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('fe8c5e0b493c08e533e9f61fdb0b47be', 'chatgpt', 'ChatGPT', 'OpenAI', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('chatgpt', 'fe8c5e0b493c08e533e9f61fdb0b47be', 'ChatGPT', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('chatgptdesktop', 'fe8c5e0b493c08e533e9f61fdb0b47be', 'ChatGPT Desktop', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b2c6bf7f70bf2e769ab046bc8113139c', 'fe8c5e0b493c08e533e9f61fdb0b47be', id, 0, 1 FROM apps WHERE id = 'com.jeffser.Alpaca' OR slug = 'com.jeffser.Alpaca' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4f156d91805157a9863b7d460206e720', 'fe8c5e0b493c08e533e9f61fdb0b47be', id, 0, 2 FROM apps WHERE id = 'io.gpt4all.gpt4all' OR slug = 'io.gpt4all.gpt4all' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '515fe1af31d5a3dc5dd494a858f34217', 'fe8c5e0b493c08e533e9f61fdb0b47be', id, 0, 3 FROM apps WHERE id = 'ai.jan.Jan' OR slug = 'ai.jan.Jan' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f6de840236f1599ceb9e5fb253d6cca9', 'fe8c5e0b493c08e533e9f61fdb0b47be', id, 0, 4 FROM apps WHERE id = 'io.github.qwersyk.Newelle' OR slug = 'io.github.qwersyk.Newelle' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '64d2ff64ac27080cc6f8fb75cdc8b720', 'fe8c5e0b493c08e533e9f61fdb0b47be', id, 0, 5 FROM apps WHERE id = 'io.github.alfianlosari.GTKChatGPT' OR slug = 'io.github.alfianlosari.GTKChatGPT' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cdaa1195d128111239c0a43bdfe066a4', 'fe8c5e0b493c08e533e9f61fdb0b47be', id, 0, 6 FROM apps WHERE id = 'dev.ibrahimcetin.reins' OR slug = 'dev.ibrahimcetin.reins' LIMIT 1;
-- Ollama GUI
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('636fcb7ea6d7eb224c698cafeafc9e34', 'ollama-gui', 'Ollama GUI', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('ollamagui', '636fcb7ea6d7eb224c698cafeafc9e34', 'Ollama GUI', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5c32591ef363ef3c1d5110ffb9387c46', '636fcb7ea6d7eb224c698cafeafc9e34', id, 0, 1 FROM apps WHERE id = 'com.jeffser.Alpaca' OR slug = 'com.jeffser.Alpaca' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cee3a13c01f974a550622b5c1162aa9c', '636fcb7ea6d7eb224c698cafeafc9e34', id, 0, 2 FROM apps WHERE id = 'ai.jan.Jan' OR slug = 'ai.jan.Jan' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f30afcee5b348920103680eac94f89d2', '636fcb7ea6d7eb224c698cafeafc9e34', id, 0, 3 FROM apps WHERE id = 'dev.ibrahimcetin.reins' OR slug = 'dev.ibrahimcetin.reins' LIMIT 1;
-- Anki
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1a4c47a38d8b9dae7800ff5eb9d97a3d', 'anki', 'Anki', NULL, (SELECT id FROM categories WHERE slug = 'education'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('anki', '1a4c47a38d8b9dae7800ff5eb9d97a3d', 'Anki', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8696fd805a925d5d6330faba4f6a2b7f', '1a4c47a38d8b9dae7800ff5eb9d97a3d', id, 1, 1 FROM apps WHERE id = 'net.ankiweb.Anki' OR slug = 'net.ankiweb.Anki' LIMIT 1;
-- Jupyter
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('77f333fa0de976bae5ac912971a993b1', 'jupyter', 'Jupyter', NULL, (SELECT id FROM categories WHERE slug = 'science'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('jupyter', '77f333fa0de976bae5ac912971a993b1', 'Jupyter', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c5f3cb985e229b0d55a3fd76c5f84e8a', '77f333fa0de976bae5ac912971a993b1', id, 0, 1 FROM apps WHERE id = 'org.jupyter.JupyterLab' OR slug = 'org.jupyter.JupyterLab' LIMIT 1;
-- MATLAB
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8998c8917ccf0292232b14459e4f8712', 'matlab', 'MATLAB', NULL, (SELECT id FROM categories WHERE slug = 'science'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('matlab', '8998c8917ccf0292232b14459e4f8712', 'MATLAB', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '82ce48e9617888ce563cacc8903f79c2', '8998c8917ccf0292232b14459e4f8712', id, 0, 1 FROM apps WHERE id = 'org.jupyter.JupyterLab' OR slug = 'org.jupyter.JupyterLab' LIMIT 1;
-- SPSS
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1f01f5a6085eb7ee4c5ee52c05ff5a9d', 'spss', 'SPSS', NULL, (SELECT id FROM categories WHERE slug = 'science'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('spss', '1f01f5a6085eb7ee4c5ee52c05ff5a9d', 'SPSS', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b5f04ea42686d2c8351925a0661854d6', '1f01f5a6085eb7ee4c5ee52c05ff5a9d', id, 0, 1 FROM apps WHERE id = 'org.jamovi.jamovi' OR slug = 'org.jamovi.jamovi' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dc507ae02f443fedea4b4e61de128118', '1f01f5a6085eb7ee4c5ee52c05ff5a9d', id, 0, 2 FROM apps WHERE id = 'org.jaspstats.JASP' OR slug = 'org.jaspstats.JASP' LIMIT 1;
-- Angry IP Scanner
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('72e6ac0c68a67589010775ba15f9418b', 'angry-ip-scanner', 'Angry IP Scanner', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('angryipscanner', '72e6ac0c68a67589010775ba15f9418b', 'Angry IP Scanner', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'a65f5964b465aa3d9ad11e18d3f2958d', '72e6ac0c68a67589010775ba15f9418b', id, 1, 1 FROM apps WHERE id = 'org.angryip.ipscan' OR slug = 'org.angryip.ipscan' LIMIT 1;
-- Advanced IP Scanner
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('2ba0d4d4c0f9177df917e554eaef2722', 'advanced-ip-scanner', 'Advanced IP Scanner', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('advancedipscanner', '2ba0d4d4c0f9177df917e554eaef2722', 'Advanced IP Scanner', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5d475d019d4c453210db781057492d0f', '2ba0d4d4c0f9177df917e554eaef2722', id, 0, 1 FROM apps WHERE id = 'org.angryip.ipscan' OR slug = 'org.angryip.ipscan' LIMIT 1;
-- Nmap
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('eb78b564fc92addc542264f88316cce8', 'nmap', 'Nmap', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('nmap', 'eb78b564fc92addc542264f88316cce8', 'Nmap', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c2ea1f8fa952b1e0d828f911c8901b5d', 'eb78b564fc92addc542264f88316cce8', id, 1, 1 FROM apps WHERE id = 'org.nmap.Zenmap' OR slug = 'org.nmap.Zenmap' LIMIT 1;
-- Feedly
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('1ca49505de9043af16c9f6f95744e82c', 'feedly', 'Feedly', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('feedly', '1ca49505de9043af16c9f6f95744e82c', 'Feedly', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7cfcfc486a9aa385b15e7b433536e416', '1ca49505de9043af16c9f6f95744e82c', id, 0, 1 FROM apps WHERE id = 'io.gitlab.news_flash.NewsFlash' OR slug = 'io.gitlab.news_flash.NewsFlash' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1c6b1769606bb47000ed8810dd56e9c3', '1ca49505de9043af16c9f6f95744e82c', id, 0, 2 FROM apps WHERE id = 'org.kde.kasts' OR slug = 'org.kde.kasts' LIMIT 1;
-- RSS Reader
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ae6806f64a975347bbb4eb11aeb21901', 'rss-reader', 'RSS Reader', NULL, (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('rssreader', 'ae6806f64a975347bbb4eb11aeb21901', 'RSS Reader', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'dbc202d4f7ebda046d0af269f1daa1f7', 'ae6806f64a975347bbb4eb11aeb21901', id, 0, 1 FROM apps WHERE id = 'io.gitlab.news_flash.NewsFlash' OR slug = 'io.gitlab.news_flash.NewsFlash' LIMIT 1;
-- Screen Recorder
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('5a05129fc82c3cea71f6c1cf6e5431ea', 'screen-recorder', 'Screen Recorder', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('screenrecorder', '5a05129fc82c3cea71f6c1cf6e5431ea', 'Screen Recorder', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '529e75061597bd93a40bed17d2a411cd', '5a05129fc82c3cea71f6c1cf6e5431ea', id, 0, 1 FROM apps WHERE id = 'io.github.seadve.Kooha' OR slug = 'io.github.seadve.Kooha' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'f78acb19edbbfa499f894ae5139e9f58', '5a05129fc82c3cea71f6c1cf6e5431ea', id, 0, 2 FROM apps WHERE id = 'com.obsproject.Studio' OR slug = 'com.obsproject.Studio' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4677b2dbe6e3c7b59b88ee3319b87731', '5a05129fc82c3cea71f6c1cf6e5431ea', id, 0, 3 FROM apps WHERE id = 'sa.sy.bluerecorder' OR slug = 'sa.sy.bluerecorder' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '58737fe4efb4d52dafe70c36e3dfc48e', '5a05129fc82c3cea71f6c1cf6e5431ea', id, 0, 4 FROM apps WHERE id = 'com.dec05eba.gpu_screen_recorder' OR slug = 'com.dec05eba.gpu_screen_recorder' LIMIT 1;
-- Snipping Tool OCR
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7b577e44b03edfdd596ba3a679c36552', 'snipping-tool-ocr', 'Snipping Tool OCR', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('snippingtoolocr', '7b577e44b03edfdd596ba3a679c36552', 'Snipping Tool OCR', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0639597563e736feb33098ee6d0d14a0', '7b577e44b03edfdd596ba3a679c36552', id, 0, 1 FROM apps WHERE id = 'com.github.dynobo.normcap' OR slug = 'com.github.dynobo.normcap' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '96f9103825606d7d97256fb79cd58cab', '7b577e44b03edfdd596ba3a679c36552', id, 0, 2 FROM apps WHERE id = 'com.github.tenderowl.frog' OR slug = 'com.github.tenderowl.frog' LIMIT 1;
-- Text Extractor
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('841547e53182c5fb767610c5ebc04683', 'text-extractor', 'Text Extractor', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('textextractor', '841547e53182c5fb767610c5ebc04683', 'Text Extractor', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ea3b8cbeacc9090fbd7111f4aede40e9', '841547e53182c5fb767610c5ebc04683', id, 0, 1 FROM apps WHERE id = 'com.github.dynobo.normcap' OR slug = 'com.github.dynobo.normcap' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1d49171d57372b7e2e7e088976754e2e', '841547e53182c5fb767610c5ebc04683', id, 0, 2 FROM apps WHERE id = 'com.github.tenderowl.frog' OR slug = 'com.github.tenderowl.frog' LIMIT 1;
-- Windows Dictation
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d42b96fee3ce0178cc6e35ed30c9e56a', 'windows-dictation', 'Windows Dictation', 'Microsoft', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsdictation', 'd42b96fee3ce0178cc6e35ed30c9e56a', 'Windows Dictation', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7851bb5403d6e4794d457c84e87dc764', 'd42b96fee3ce0178cc6e35ed30c9e56a', id, 0, 1 FROM apps WHERE id = 'io.github.seadve.Kooha' OR slug = 'io.github.seadve.Kooha' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c2b18d02058eda3af673904a8ff964bc', 'd42b96fee3ce0178cc6e35ed30c9e56a', id, 0, 2 FROM apps WHERE id = 'ink.whis.Whis' OR slug = 'ink.whis.Whis' LIMIT 1;
-- Windows Emoji Picker
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('ddd23c5d206fa7d33b9d366273843282', 'windows-emoji-picker', 'Windows Emoji Picker', 'Microsoft', (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('windowsemojipicker', 'ddd23c5d206fa7d33b9d366273843282', 'Windows Emoji Picker', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9cf78c776514f33407067e48d7185da4', 'ddd23c5d206fa7d33b9d366273843282', id, 0, 1 FROM apps WHERE id = 'it.mijorus.smile' OR slug = 'it.mijorus.smile' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8265c6a65f548c6bb0bfc5fe19079f69', 'ddd23c5d206fa7d33b9d366273843282', id, 0, 2 FROM apps WHERE id = 'com.tomjwatson.Emote' OR slug = 'com.tomjwatson.Emote' LIMIT 1;
-- HashCalc
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('42bb4298080eb52c9e90fcf745e3800e', 'hashcalc', 'HashCalc', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('hashcalc', '42bb4298080eb52c9e90fcf745e3800e', 'HashCalc', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '355a36fab57778a452a1d6d38b6810e6', '42bb4298080eb52c9e90fcf745e3800e', id, 0, 1 FROM apps WHERE id = 'org.gtkhash.gtkhash' OR slug = 'org.gtkhash.gtkhash' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'fe1997850c53896f2ca91b8b25dc471f', '42bb4298080eb52c9e90fcf745e3800e', id, 0, 2 FROM apps WHERE id = 'dev.geopjr.Collision' OR slug = 'dev.geopjr.Collision' LIMIT 1;
-- md5sum
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('14878ff831f835986198e6fed746f83d', 'md5sum', 'md5sum', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('md5sum', '14878ff831f835986198e6fed746f83d', 'md5sum', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '29948942ce9fe4091d1c85415a181250', '14878ff831f835986198e6fed746f83d', id, 0, 1 FROM apps WHERE id = 'org.gtkhash.gtkhash' OR slug = 'org.gtkhash.gtkhash' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3bf5037316a52b8244ae4de08c421ff5', '14878ff831f835986198e6fed746f83d', id, 0, 2 FROM apps WHERE id = 'dev.geopjr.Collision' OR slug = 'dev.geopjr.Collision' LIMIT 1;
-- Adobe Premiere Pro
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('fa9afcb450a2ab4b076624f8c9cb9cf6', 'adobe-premiere-pro', 'Adobe Premiere Pro', 'Adobe', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobepremierepro', 'fa9afcb450a2ab4b076624f8c9cb9cf6', 'Adobe Premiere Pro', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('premierepro', 'fa9afcb450a2ab4b076624f8c9cb9cf6', 'Premiere Pro', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('adobepremiere', 'fa9afcb450a2ab4b076624f8c9cb9cf6', 'Adobe Premiere', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4bdb75e607a6de75c036ae6367ec97a8', 'fa9afcb450a2ab4b076624f8c9cb9cf6', id, 0, 1 FROM apps WHERE id = 'org.kde.kdenlive' OR slug = 'org.kde.kdenlive' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3ce0541280ec62910b4868a0150595ea', 'fa9afcb450a2ab4b076624f8c9cb9cf6', id, 0, 2 FROM apps WHERE id = 'org.openshot.OpenShot' OR slug = 'org.openshot.OpenShot' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '75a0f66a4e42bd3204d865e9831af6b4', 'fa9afcb450a2ab4b076624f8c9cb9cf6', id, 0, 3 FROM apps WHERE id = 'org.shotcut.Shotcut' OR slug = 'org.shotcut.Shotcut' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b81ab9390cff5bf251fc203890e8c26a', 'fa9afcb450a2ab4b076624f8c9cb9cf6', id, 0, 4 FROM apps WHERE id = 'org.pitivi.Pitivi' OR slug = 'org.pitivi.Pitivi' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd4ea03a69e204a4b5fc1cb9d03b50036', 'fa9afcb450a2ab4b076624f8c9cb9cf6', id, 0, 5 FROM apps WHERE id = 'io.github.jliljebl.Flowblade' OR slug = 'io.github.jliljebl.Flowblade' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2d000490a4453da903d8c02751df5678', 'fa9afcb450a2ab4b076624f8c9cb9cf6', id, 0, 6 FROM apps WHERE id = 'org.olivevideoeditor.Olive' OR slug = 'org.olivevideoeditor.Olive' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e8b5b309983e5fed901dcc78c24e793c', 'fa9afcb450a2ab4b076624f8c9cb9cf6', id, 0, 7 FROM apps WHERE id = 'org.avidemux.Avidemux' OR slug = 'org.avidemux.Avidemux' LIMIT 1;
-- Microsoft Paint
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('fbaf0a6a725fe6f8e50048bdff11b588', 'microsoft-paint', 'Microsoft Paint', 'Microsoft', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('microsoftpaint', 'fbaf0a6a725fe6f8e50048bdff11b588', 'Microsoft Paint', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('paint', 'fbaf0a6a725fe6f8e50048bdff11b588', 'Paint', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mspaint', 'fbaf0a6a725fe6f8e50048bdff11b588', 'MS Paint', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '208ea33b7e79aeddfbf1583a7a8ffdf6', 'fbaf0a6a725fe6f8e50048bdff11b588', id, 0, 1 FROM apps WHERE id = 'org.kde.kolourpaint' OR slug = 'org.kde.kolourpaint' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9f8437230bd74cd425193ad57e7a9daa', 'fbaf0a6a725fe6f8e50048bdff11b588', id, 0, 2 FROM apps WHERE id = 'com.github.PintaProject.Pinta' OR slug = 'com.github.PintaProject.Pinta' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '86a5c1ee6695922d3d032f6f14e652df', 'fbaf0a6a725fe6f8e50048bdff11b588', id, 0, 3 FROM apps WHERE id = 'io.photoflare.photoflare' OR slug = 'io.photoflare.photoflare' LIMIT 1;
-- UniKey
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('219c9a0bf9120444cadbd732ac9cba57', 'unikey', 'UniKey', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('unikey', '219c9a0bf9120444cadbd732ac9cba57', 'UniKey', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('unikeynt', '219c9a0bf9120444cadbd732ac9cba57', 'UniKeyNT', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('unikeytoolkit', '219c9a0bf9120444cadbd732ac9cba57', 'Unikey Toolkit', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '5197f045a72c1454424bce09a9aadb2d', '219c9a0bf9120444cadbd732ac9cba57', id, 0, 1 FROM apps WHERE id = 'fcitx5-lotus' OR slug = 'fcitx5-lotus' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '6e03cc2f72af3eb8df3e4bf63e9bffc3', '219c9a0bf9120444cadbd732ac9cba57', id, 0, 2 FROM apps WHERE id = 'org.fcitx.Fcitx5' OR slug = 'org.fcitx.Fcitx5' LIMIT 1;
-- EVKey
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7da8fc113ee1c03c309a2ae3af96eb8f', 'evkey', 'EVKey', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('evkey', '7da8fc113ee1c03c309a2ae3af96eb8f', 'EVKey', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '614b7e5653ad972d1c127af417dda6cc', '7da8fc113ee1c03c309a2ae3af96eb8f', id, 0, 1 FROM apps WHERE id = 'fcitx5-lotus' OR slug = 'fcitx5-lotus' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '7354cf64c35916c56362eec2ce5120c5', '7da8fc113ee1c03c309a2ae3af96eb8f', id, 0, 2 FROM apps WHERE id = 'org.fcitx.Fcitx5' OR slug = 'org.fcitx.Fcitx5' LIMIT 1;
-- OpenKey
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('0e6d0a8fbe82e7723cc95d08ae41038a', 'openkey', 'OpenKey', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('openkey', '0e6d0a8fbe82e7723cc95d08ae41038a', 'OpenKey', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2781696764bea2dc900d5c472dceadb4', '0e6d0a8fbe82e7723cc95d08ae41038a', id, 0, 1 FROM apps WHERE id = 'fcitx5-lotus' OR slug = 'fcitx5-lotus' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'bdd488e5d5bb0fde3ef0f536a3ed6d15', '0e6d0a8fbe82e7723cc95d08ae41038a', id, 0, 2 FROM apps WHERE id = 'org.fcitx.Fcitx5' OR slug = 'org.fcitx.Fcitx5' LIMIT 1;
-- Vietkey
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('08c8dd2d0abe2013551a3726c0f9ef44', 'vietkey', 'Vietkey', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('vietkey', '08c8dd2d0abe2013551a3726c0f9ef44', 'Vietkey', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '0020ef3fc91ac67b51134c6cf402bafc', '08c8dd2d0abe2013551a3726c0f9ef44', id, 0, 1 FROM apps WHERE id = 'fcitx5-lotus' OR slug = 'fcitx5-lotus' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c459dff45235f03e1e6a09f4976207ed', '08c8dd2d0abe2013551a3726c0f9ef44', id, 0, 2 FROM apps WHERE id = 'org.fcitx.Fcitx5' OR slug = 'org.fcitx.Fcitx5' LIMIT 1;
-- GoTiengViet
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('252e55793e1640c3c22b23c377377c93', 'gotiengviet', 'GoTiengViet', NULL, (SELECT id FROM categories WHERE slug = 'utility'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('gotiengviet', '252e55793e1640c3c22b23c377377c93', 'GoTiengViet', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c89f26f24e22756d459ba79618ace4dc', '252e55793e1640c3c22b23c377377c93', id, 0, 1 FROM apps WHERE id = 'fcitx5-lotus' OR slug = 'fcitx5-lotus' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '886cf96d5b73d8804f2ddddc3cef4471', '252e55793e1640c3c22b23c377377c93', id, 0, 2 FROM apps WHERE id = 'org.fcitx.Fcitx5' OR slug = 'org.fcitx.Fcitx5' LIMIT 1;
-- Cốc Cốc
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('71f08cba79ef9c9a47e2dcec877c6816', 'coc-coc', 'Cốc Cốc', 'Cốc Cốc', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('coccoc', '71f08cba79ef9c9a47e2dcec877c6816', 'Cốc Cốc', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('coccocbrowser', '71f08cba79ef9c9a47e2dcec877c6816', 'Coc Coc Browser', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '8581f71ef08f24e1d80f2a0234219a9e', '71f08cba79ef9c9a47e2dcec877c6816', id, 0, 1 FROM apps WHERE id = 'org.mozilla.firefox' OR slug = 'org.mozilla.firefox' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '9516fb04ee541a11a6690e14943c58bf', '71f08cba79ef9c9a47e2dcec877c6816', id, 0, 2 FROM apps WHERE id = 'com.google.Chrome' OR slug = 'com.google.Chrome' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd9929da4cbfe159708831ba40b3680b1', '71f08cba79ef9c9a47e2dcec877c6816', id, 0, 3 FROM apps WHERE id = 'org.chromium.Chromium' OR slug = 'org.chromium.Chromium' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'cad2e1176ff72fe9a71f3425128b34ed', '71f08cba79ef9c9a47e2dcec877c6816', id, 0, 4 FROM apps WHERE id = 'com.brave.Browser' OR slug = 'com.brave.Browser' LIMIT 1;
-- UltraViewer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('6b96ee1e9b4b6fdeecb5a434b81156bb', 'ultraviewer', 'UltraViewer', 'DucFabulous', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('ultraviewer', '6b96ee1e9b4b6fdeecb5a434b81156bb', 'UltraViewer', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1abfc30dea8b56d4a654fa203a20ac58', '6b96ee1e9b4b6fdeecb5a434b81156bb', id, 0, 1 FROM apps WHERE id = 'com.rustdesk.RustDesk' OR slug = 'com.rustdesk.RustDesk' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '4d1d7ffe53f050affe5cc926ceff6028', '6b96ee1e9b4b6fdeecb5a434b81156bb', id, 0, 2 FROM apps WHERE id = 'com.anydesk.Anydesk' OR slug = 'com.anydesk.Anydesk' LIMIT 1;
-- Zalo
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('7a6564ef4d9f0e10f58fe220d43d8c72', 'zalo', 'Zalo', 'VNG', (SELECT id FROM categories WHERE slug = 'network'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('zalo', '7a6564ef4d9f0e10f58fe220d43d8c72', 'Zalo', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('zalopc', '7a6564ef4d9f0e10f58fe220d43d8c72', 'Zalo PC', 1);
-- PhotoScape
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('4940ce9fd10fcb080fc84a921fa7e2c8', 'photoscape', 'PhotoScape', 'MOOII Tech', (SELECT id FROM categories WHERE slug = 'graphics'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('photoscape', '4940ce9fd10fcb080fc84a921fa7e2c8', 'PhotoScape', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('photoscapex', '4940ce9fd10fcb080fc84a921fa7e2c8', 'PhotoScape X', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '50402a5d38629404a448825f43a32bc6', '4940ce9fd10fcb080fc84a921fa7e2c8', id, 0, 1 FROM apps WHERE id = 'com.github.PintaProject.Pinta' OR slug = 'com.github.PintaProject.Pinta' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'ca6da3bf67e86d7f5e3e5790211fe6ad', '4940ce9fd10fcb080fc84a921fa7e2c8', id, 0, 2 FROM apps WHERE id = 'io.photoflare.photoflare' OR slug = 'io.photoflare.photoflare' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd79624a82d86951938be76526f5e374a', '4940ce9fd10fcb080fc84a921fa7e2c8', id, 0, 3 FROM apps WHERE id = 'org.gimp.GIMP' OR slug = 'org.gimp.GIMP' LIMIT 1;
-- ProShow Producer
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('79a5968324e95c5757513f351b2eba2c', 'proshow-producer', 'ProShow Producer', 'Photodex', (SELECT id FROM categories WHERE slug = 'audiovideo'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('proshowproducer', '79a5968324e95c5757513f351b2eba2c', 'ProShow Producer', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('proshowgold', '79a5968324e95c5757513f351b2eba2c', 'ProShow Gold', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('proshow', '79a5968324e95c5757513f351b2eba2c', 'ProShow', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '1552d4e64cde2935c1f9b525468db0d8', '79a5968324e95c5757513f351b2eba2c', id, 0, 1 FROM apps WHERE id = 'org.kde.kdenlive' OR slug = 'org.kde.kdenlive' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '37432c4c9dbc376f601a2f5d5a12cf4c', '79a5968324e95c5757513f351b2eba2c', id, 0, 2 FROM apps WHERE id = 'org.shotcut.Shotcut' OR slug = 'org.shotcut.Shotcut' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'e51c7fb5279ca291521ff6dc6905353a', '79a5968324e95c5757513f351b2eba2c', id, 0, 3 FROM apps WHERE id = 'org.openshot.OpenShot' OR slug = 'org.openshot.OpenShot' LIMIT 1;
-- MathType
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('54452f66083eebf4865cbe275e8d6b5b', 'mathtype', 'MathType', 'Wiris', (SELECT id FROM categories WHERE slug = 'office'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('mathtype', '54452f66083eebf4865cbe275e8d6b5b', 'MathType', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '20fb472bdc759d3afcc3648ba2f9fab3', '54452f66083eebf4865cbe275e8d6b5b', id, 0, 1 FROM apps WHERE id = 'org.libreoffice.LibreOffice' OR slug = 'org.libreoffice.LibreOffice' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'c52ea965bfc417d47156d15f8332ca25', '54452f66083eebf4865cbe275e8d6b5b', id, 0, 2 FROM apps WHERE id = 'org.texstudio.TeXstudio' OR slug = 'org.texstudio.TeXstudio' LIMIT 1;
-- The Geometer's Sketchpad
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('d783cd7e20305f864481e0ee514b8f2f', 'the-geometer-s-sketchpad', 'The Geometer''s Sketchpad', NULL, (SELECT id FROM categories WHERE slug = 'education'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('thegeometerssketchpad', 'd783cd7e20305f864481e0ee514b8f2f', 'The Geometer''s Sketchpad', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('geometerssketchpad', 'd783cd7e20305f864481e0ee514b8f2f', 'Geometer''s Sketchpad', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('gsp', 'd783cd7e20305f864481e0ee514b8f2f', 'GSP', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '281e8eed7959ba12d95f372c2491882a', 'd783cd7e20305f864481e0ee514b8f2f', id, 0, 1 FROM apps WHERE id = 'org.geogebra.GeoGebra' OR slug = 'org.geogebra.GeoGebra' LIMIT 1;
-- Cabri
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('33b3f745cef2febb7f69649e939429f9', 'cabri', 'Cabri', NULL, (SELECT id FROM categories WHERE slug = 'education'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cabri', '33b3f745cef2febb7f69649e939429f9', 'Cabri', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cabrigeometry', '33b3f745cef2febb7f69649e939429f9', 'Cabri Geometry', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('cabri3d', '33b3f745cef2febb7f69649e939429f9', 'Cabri 3D', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '15f3a2ac48cc3039fd43e7660172225d', '33b3f745cef2febb7f69649e939429f9', id, 0, 1 FROM apps WHERE id = 'org.geogebra.GeoGebra' OR slug = 'org.geogebra.GeoGebra' LIMIT 1;
-- TypingMaster
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('399e9b3400c613d376fa81eadd1632dd', 'typingmaster', 'TypingMaster', NULL, (SELECT id FROM categories WHERE slug = 'education'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('typingmaster', '399e9b3400c613d376fa81eadd1632dd', 'TypingMaster', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '277e509ec5bf393c187aa60d8df54aff', '399e9b3400c613d376fa81eadd1632dd', id, 0, 1 FROM apps WHERE id = 'org.kde.ktouch' OR slug = 'org.kde.ktouch' LIMIT 1;
-- Scratch
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('8153e568d771abe2465252a4da92d173', 'scratch', 'Scratch', 'MIT', (SELECT id FROM categories WHERE slug = 'education'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('scratch', '8153e568d771abe2465252a4da92d173', 'Scratch', 1);
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('scratchdesktop', '8153e568d771abe2465252a4da92d173', 'Scratch Desktop', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '3d9a826ffa4959d0e4db2716f737b2ca', '8153e568d771abe2465252a4da92d173', id, 1, 1 FROM apps WHERE id = 'edu.mit.Scratch' OR slug = 'edu.mit.Scratch' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'd0e78a54b7e538cf37f642009b4773e8', '8153e568d771abe2465252a4da92d173', id, 0, 2 FROM apps WHERE id = 'org.turbowarp.TurboWarp' OR slug = 'org.turbowarp.TurboWarp' LIMIT 1;
-- UltraISO
INSERT OR IGNORE INTO software (id, slug, name, vendor, category_id, status) VALUES ('612c32e1e7eac143b14319957c5c7fca', 'ultraiso', 'UltraISO', 'EZB Systems', (SELECT id FROM categories WHERE slug = 'system'), 'approved');
INSERT OR IGNORE INTO software_names (name_key, software_id, name, shown) VALUES ('ultraiso', '612c32e1e7eac143b14319957c5c7fca', 'UltraISO', 1);
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT '2fc27ea2e20ee157298a9f78d755b6d1', '612c32e1e7eac143b14319957c5c7fca', id, 0, 1 FROM apps WHERE id = 'io.gitlab.adhami3310.Impression' OR slug = 'io.gitlab.adhami3310.Impression' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'b4f1336f57b403a7285594ab87259bb1', '612c32e1e7eac143b14319957c5c7fca', id, 0, 2 FROM apps WHERE id = 'org.fedoraproject.MediaWriter' OR slug = 'org.fedoraproject.MediaWriter' LIMIT 1;
INSERT OR IGNORE INTO alternatives (id, software_id, app_id, is_same, seed_rank) SELECT 'acba2c3436eba91d7862c874d58f7b9f', '612c32e1e7eac143b14319957c5c7fca', id, 0, 3 FROM apps WHERE id = 'com.system76.Popsicle' OR slug = 'com.system76.Popsicle' LIMIT 1;
