-- Allow the $50K and $75K investment amounts on the existing corum_leads table.
-- Run once in Supabase > SQL Editor > New query > Run.
alter table public.corum_leads drop constraint if exists corum_leads_investment_amount_check;
alter table public.corum_leads add constraint corum_leads_investment_amount_check
  check (investment_amount in ('50k', '75k', '100k', '200k', '300k', '400k', '500k_plus'));
