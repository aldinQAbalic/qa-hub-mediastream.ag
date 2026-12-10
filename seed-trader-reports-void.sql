-- Trader → Reports: TC za provjeru Void (i Half-won) oklada u reportu.
-- wrangler d1 execute qa-hub-mediastream-db --remote --file=./seed-trader-reports-void.sql

INSERT INTO player_test_cases (suite, module, tc_code, title, tc_type, priority, preconditions, steps, test_data, expected, admin_check, bug_links, images, order_index, created_by) SELECT 'trader', 'Reports', 'TRR-21', 'Void i Half-won oklade – Profit u reportu', 'Pozitivni', 'High', 'Admin – korisnik iz grupe trader. Stranica: Trader → Reports (/trader/reports).
Testni igrač bez drugih tiketa u danu testiranja (npr. staging-2: (1748) +4523253525).
Obračunati tiketi istog dana:
- 2 single tiketa po 10 € čija je oklada VOID (void factor 1.00, settled odds 1.00, isplata 10 € = povrat uloga; rezultat tiketa u adminu: Won)
- 1 single 10 € sa HALF-WON okladom (void factor 0.50, npr. @1.28 → settled odds 1.14, isplata 11,40 €)
- kontrolni tiketi: Won, Lost, Sold (cash-out), combi, sistem 2/3, jedan Canceled i jedan Pending
Zapiši ID, ulog, kvotu, isplatu i rezultat svakog tiketa.', '["Otvori Trader → Reports, ostavi zadani Settlement date (danas), Customer = testni igrač, klikni Filter.", "Result of bet = Void → Filter.", "Result of bet = Half-won → Filter.", "Result of ticket = Won → Filter (void tiketi imaju rezultat tiketa Won).", "Uporedi sa ručnim izračunom: Profit = ulog − isplata (iz ugla kladionice); Profit/Turnover % = Profit / Turnover."]', 'SPORTS-391 · Trader → Reports · Void', 'Void oklada: isplata = ulog (settled odds 1.00), pa je Profit 0,00 € i Profit/Turnover 0,00 %.
Primjer (2 void tiketa po 10 €): Result of bet = Void → Tickets 2, Bets 2, Turnover 20,00 €, Profit 0,00 €, 0 %.
Half-won (10 € @1.28, isplata 11,40 €): Turnover 10,00 €, Profit −1,40 €, −14 %.
Ukupni report ne smije sadržavati povrat uloga void oklada kao profit kladionice.
Referentne vrijednosti (staging-2, 10.12.2026, igrač 1748 – 9 obračunatih tiketa):
- Bez dodatnih filtera: Tickets 9, Bets 12, Turnover 90,00, Profit −153,68, −170,76 %
- Result of ticket = Won: 6 / 9, 60,00, −174,34, −290,57 %
- Result of ticket = Lost: 2 / 2, 20,00, +20,00, +100 %
- Result of ticket = Sold: 1 / 1, 10,00, +0,66, +6,6 %
- Result of bet = Void: 2 / 2, 20,00, 0,00, 0 %
- Result of bet = Half-won: 1 / 1, 10,00, −1,40, −14 %
Poznati bug (10.12.2026, High): void oklada se računa kao profit kladionice – Void filter daje Profit +20,00 € / 100 %, ukupno −133,69 € / −148,56 % umjesto −153,68 € / −170,76 %. Turnover je bio 0,01 € manji (zaokruživanje).', 'Tickets: detalji void tiketa – Void Factor 1.00, Settled Odds 1.00, Balance transactions: Purchase −10,00 i Profit +10,00 (Total 0,00 €).', '', '[]', 20, 'Claude' WHERE NOT EXISTS (SELECT 1 FROM player_test_cases WHERE suite = 'trader' AND tc_code = 'TRR-21');
