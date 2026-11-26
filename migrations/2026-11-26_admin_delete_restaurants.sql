-- Without a DELETE policy, the admin "Disapprove" action silently deleted 0 rows.
create policy "restaurants_admin_delete" on public.restaurants
  for delete using (auth_role() = 'admin'::user_role);
