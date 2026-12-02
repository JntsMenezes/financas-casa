-- Caixinha em moeda estrangeira (01/12/2026). Ex.: comprar euro aos poucos para a cidadania.
-- caixinhas.moeda: null = real; 'EUR' ou 'USD' = o saldo e o objetivo da caixinha são nessa moeda.
-- lancamentos.valor_moeda: quanto foi comprado (guardar) ou usado (resgate) na moeda da caixinha.
-- O valor em R$ continua em lancamentos.valor: é o que saiu ou voltou para a conta.
alter table public.caixinhas add column moeda text check (moeda in ('EUR', 'USD'));
alter table public.lancamentos add column valor_moeda numeric check (valor_moeda > 0 and valor_moeda < 10000000);
