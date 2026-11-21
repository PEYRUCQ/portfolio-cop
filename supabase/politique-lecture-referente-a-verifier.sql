-- À examiner dans Supabase SQL Editor AVANT exécution.
-- Lecture de allowed_members uniquement par un utilisateur référent authentifié.
-- Ne donne aucun accès aux étudiants à la liste complète.
ALTER TABLE public.allowed_members ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "referent_can_read_allowed_members" ON public.allowed_members;
CREATE POLICY "referent_can_read_allowed_members" ON public.allowed_members
FOR SELECT TO authenticated USING (
 EXISTS (SELECT 1 FROM public.profiles p WHERE p.user_id = auth.uid() AND p.role = 'referent')
);
-- IMPORTANT : vérifier que la politique SELECT existante sur profiles
-- autorise le référent à consulter les profils étudiants, sans récursion RLS.
-- Vérifier aussi que le référent peut lire les portfolios pédagogiques.
