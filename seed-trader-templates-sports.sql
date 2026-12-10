-- Trader → Risk Templates: provjera DANGEROUS (najrizičnijeg) templatea po sportu – TRT-16 do TRT-25.
-- wrangler d1 execute qa-hub-mediastream-db --remote --file=./seed-trader-templates-sports.sql

INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-16', 'Ice Hockey: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'High', 'Admin – korisnik sa ulogom trader.
Prematch meč za Ice Hockey (hokej) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = Ice Hockey i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za Ice Hockey; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za Ice Hockey (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. 1 X 2 / Winner (incl. OT)), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: Ice Hockey · Template: DANGEROUS (ili najrizičniji)', 'Za Ice Hockey postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = Ice Hockey): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 15, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-16');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-17', 'Basketball: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'High', 'Admin – korisnik sa ulogom trader.
Prematch meč za Basketball (košarka) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = Basketball i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za Basketball; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za Basketball (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. Winner (incl. OT)), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: Basketball · Template: DANGEROUS (ili najrizičniji)', 'Za Basketball postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = Basketball): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 16, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-17');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-18', 'Tennis: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'High', 'Admin – korisnik sa ulogom trader.
Prematch meč za Tennis (tenis) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = Tennis i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za Tennis; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za Tennis (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. Winner meča (bez neriješenog)), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: Tennis · Template: DANGEROUS (ili najrizičniji)', 'Za Tennis postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = Tennis): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 17, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-18');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-19', 'American Football: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'Medium', 'Admin – korisnik sa ulogom trader.
Prematch meč za American Football (američki fudbal) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = American Football i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za American Football; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za American Football (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. 1 - 2 (+OT)), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: American Football · Template: DANGEROUS (ili najrizičniji)', 'Za American Football postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = American Football): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 18, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-19');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-20', 'MMA: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'Medium', 'Admin – korisnik sa ulogom trader.
Prematch meč za MMA (MMA) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = MMA i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za MMA; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za MMA (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. Winner borbe), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: MMA · Template: DANGEROUS (ili najrizičniji)', 'Za MMA postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = MMA): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 19, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-20');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-21', 'Darts: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'Medium', 'Admin – korisnik sa ulogom trader.
Prematch meč za Darts (pikado) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = Darts i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za Darts; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za Darts (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. Winner meča), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: Darts · Template: DANGEROUS (ili najrizičniji)', 'Za Darts postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = Darts): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 20, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-21');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-22', 'Rugby: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'Medium', 'Admin – korisnik sa ulogom trader.
Prematch meč za Rugby (ragbi) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = Rugby i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za Rugby; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za Rugby (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. 1 X 2), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: Rugby · Template: DANGEROUS (ili najrizičniji)', 'Za Rugby postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = Rugby): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 21, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-22');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-23', 'Table Tennis: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'Medium', 'Admin – korisnik sa ulogom trader.
Prematch meč za Table Tennis (stoni tenis) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = Table Tennis i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za Table Tennis; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za Table Tennis (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. Winner meča), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: Table Tennis · Template: DANGEROUS (ili najrizičniji)', 'Za Table Tennis postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = Table Tennis): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 22, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-23');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-24', 'Baseball: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'Medium', 'Admin – korisnik sa ulogom trader.
Prematch meč za Baseball (bejzbol) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).', '["Trader → Risk templates: filtriraj Sport = Baseball i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za Baseball; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za Baseball (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. Winner (incl. OT)), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: Baseball · Template: DANGEROUS (ili najrizičniji)', 'Za Baseball postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = Baseball): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 23, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-24');
INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, images, order_index, created_by) SELECT 'trader', 'Risk Templates', 'TRT-25', 'eSport: DANGEROUS (najrizičniji) template – limit i Bet acceptance', 'Pozitivni', 'Medium', 'Admin – korisnik sa ulogom trader.
Prematch meč za eSport (eSport (Counter-Strike, League of Legends, ESoccer)) u ponudi na webu.
Testni igrač sa stanjem (Internet).
Otvoreni Bet acceptance i Risks (Auto-refresh).
eSport ima više sportova (Counter-Strike, League of Legends, ESoccer) – test uradi za bar jedan, a templatee provjeri za sve.', '["Trader → Risk templates: filtriraj Sport = eSport (i ostale eSport sportove) i zabilježi templatee (Match Limit, Outright Limit, Live Limit Increment, Priority, Default, Active).", "Odaberi DANGEROUS template za eSport; ako ga nema, uzmi najrizičniji template (najmanji Match Limit / najveći Priority).", "Dodijeli taj template prematch meču za eSport (Events → meč → Edit → Risk template) i sačuvaj.", "Kao igrač uplati tiket ispod limita (npr. Winner meča/mape), pa tiket koji probija limit.", "U Bet acceptance prihvati tiket (Accept) i provjeri Risks.", "Uplati još jedan mali tiket na isti meč, pa ga odbij (Decline).", "Vrati prvobitni template meča."]', 'Sport: eSport · Template: DANGEROUS (ili najrizičniji)', 'Za eSport postoje templatei u Risk templates, sa jednim Default templateom i ispravnim vrijednostima (zabilježiti nazive i limite).
Dodjela templatea meču prikazuje "Record updated!" i template je vidljiv u detaljima meča.
Uplata ispod limita se prihvata automatski; uplata koja probija limit ide u Bet acceptance.
Nakon Accept: Usage u Risks prelazi 100 % i crven je; svaka sljedeća uplata na meč ide na odobrenje.
Nakon Decline: ulog se vraća igraču, Risks se ne mijenja.
Ako za sport ne postoji DANGEROUS template ili Default – zabilježiti (moguć propust u konfiguraciji).', 'Risk templates (Sport = eSport): lista templatea.
Events → meč: Risk template + Audit log.
Trader → Risks: red za meč sa Limit = Match Limit templatea, Usage > 100 % crveno.
Bet acceptance: prihvaćen i odbijen tiket sa trader-om i vremenom.', '[{"src": "/player-guide/trt-01-templates.jpg", "caption": "Primjer: Risk templates za Soccer (filter po sportu)"}, {"src": "/player-guide/trt-03-risks.jpg", "caption": "Trader → Risks: Usage crveno kad je limit probijen (target zamagljen)"}]', 24, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRT-25');
