export interface Practitioner {
  id: string
  company_id: string
  name: string
  initials: string
  color: string
  weekly_days: number[]  // 1=lun .. 6=sam
  active: boolean
  sort_order: number
}

// Affichees dans les carres de presence remplis : les initiales choisies
// par l'utilisateur, ou a defaut les 2 premieres lettres du nom.
export function practitionerInitials(pr: Practitioner): string {
  return (pr.initials?.trim() || pr.name.trim().slice(0, 2)).toUpperCase()
}

export interface PractitionerPresenceRow {
  id: string
  practitioner_id: string
  date: string
  present: boolean
}

// 1=lun .. 6=sam - l'agenda n'affiche que lundi-vendredi pour les plannings
// des employes, mais la bande de presence des praticiens va jusqu'au samedi
// (demande explicite, Prompt praticiens).
export const PRACTITIONER_DAYS = [
  { n: 1, l: 'Lundi' }, { n: 2, l: 'Mardi' }, { n: 3, l: 'Mercredi' },
  { n: 4, l: 'Jeudi' }, { n: 5, l: 'Vendredi' }, { n: 6, l: 'Samedi' },
]

export const PRACTITIONER_COLORS = [
  '#6366f1', '#10b981', '#f59e0b', '#ef4444', '#8b5cf6', '#0ea5e9', '#ec4899', '#14b8a6',
]
