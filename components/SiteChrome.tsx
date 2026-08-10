import Link from "next/link";

export function Header() {
  return <header className="site-header"><Link className="brand" href="/"><span className="brand-mark">L</span><span>Legacy & Life<small>Protection for every chapter</small></span></Link><nav aria-label="Primary navigation"><Link href="/coverage/term">Life Insurance</Link><Link href="/coverage/annuities">Retirement</Link><Link href="/#how">How It Works</Link><Link href="/scholarships">Scholarships</Link><Link href="/resources">Resources</Link></nav><Link className="button button-small" href="/get-coverage">Get Coverage</Link></header>;
}

export function Footer() {
  return <footer><div><div className="brand brand-light"><span className="brand-mark">L</span><span>Legacy & Life<small>Coverage for today. A legacy for generations.</small></span></div><p>Educational guidance and personal support from licensed insurance professionals.</p></div><div><strong>Explore</strong><Link href="/coverage/term">Term Life</Link><Link href="/coverage/whole">Whole Life</Link><Link href="/coverage/iul">IUL</Link><Link href="/coverage/final-expense">Final Expense</Link><Link href="/coverage/annuities">Annuities</Link></div><div><strong>Resources</strong><Link href="/resources#calculator">Coverage estimator</Link><Link href="/resources#quiz">Protection quiz</Link><Link href="/scholarships">Scholarships</Link><Link href="/admin">Agent portal</Link></div><div><strong>Important</strong><Link href="/legal/privacy">Privacy Policy</Link><Link href="/legal/terms">Terms of Use</Link><Link href="/legal/sms">SMS Terms</Link><Link href="/contact">Contact</Link></div><p className="fineprint">Insurance products and availability vary by state, carrier, eligibility, underwriting, and individual circumstances. Information on this site is educational and is not financial, tax, legal, or insurance advice. [LICENSING INFORMATION TO BE INSERTED]</p></footer>;
}

export function AppShell({children}:{children:React.ReactNode}) { return <><Header/>{children}<Footer/><Link className="mobile-cta" href="/get-coverage">Get My Free Coverage Review</Link></>; }
