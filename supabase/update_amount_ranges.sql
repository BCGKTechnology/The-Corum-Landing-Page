-- Match the investment amount options to the partner (Rafael's) webinar form.
-- New options: $100K, $100K to $250K, $250K to $500K, $500K+, Still deciding.
-- The old values stay allowed so leads already in the table remain valid.
-- Run once in Supabase > SQL Editor > New query > Run.
alter table public.corum_leads drop constraint if exists corum_leads_investment_amount_check;
alter table public.corum_leads add constraint corum_leads_investment_amount_check
  check (investment_amount in (
    '100k', '100k_250k', '250k_500k', '500k_plus', 'still_deciding',
    '50k', '75k', '200k', '300k', '400k'
  ));
