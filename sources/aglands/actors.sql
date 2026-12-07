SELECT * from public.actors ac
left join public.addresses ad ON (ac.address=ad.address_id) 