export function parseManualDate(value: string): string | null {
  const input = value.trim();
  if (!input) return '';

  let year: number;
  let month: number;
  let day: number;
  const isoMatch = input.match(/^(\d{4})-(\d{1,2})-(\d{1,2})$/);
  const manualMatch = input.match(/^(\d{1,2})[./-](\d{1,2})[./-](\d{4})$/);

  if (isoMatch) {
    year = Number(isoMatch[1]);
    month = Number(isoMatch[2]);
    day = Number(isoMatch[3]);
  } else if (manualMatch) {
    day = Number(manualMatch[1]);
    month = Number(manualMatch[2]);
    year = Number(manualMatch[3]);
    if (month > 12 && day <= 12) [day, month] = [month, day];
  } else {
    return null;
  }

  const parsed = new Date(Date.UTC(year, month - 1, day));
  if (
    year < 1000 ||
    parsed.getUTCFullYear() !== year ||
    parsed.getUTCMonth() !== month - 1 ||
    parsed.getUTCDate() !== day
  ) {
    return null;
  }

  return `${year.toString().padStart(4, '0')}-${month.toString().padStart(2, '0')}-${day.toString().padStart(2, '0')}`;
}

export function formatManualDate(value: string): string {
  const parsed = parseManualDate(value);
  if (parsed === null) return value;
  if (!parsed) return '';
  const [year, month, day] = parsed.split('-');
  return `${day}/${month}/${year}`;
}
