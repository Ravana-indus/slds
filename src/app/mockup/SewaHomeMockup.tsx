"use client";

import Image from "next/image";
import { useMemo, useState, type ComponentType } from "react";
import {
  Bell,
  CalendarCheck,
  Car,
  CaretRight,
  ChatCircleText,
  CheckCircle,
  FileText,
  GraduationCap,
  Heartbeat,
  House,
  IdentificationCard,
  Lifebuoy,
  MagnifyingGlass,
  MapPin,
  Receipt,
  ShieldCheck,
  SquaresFour,
  UserCircle,
  WarningCircle,
  type IconProps,
} from "@phosphor-icons/react";

type Service = {
  id: string;
  label: string;
  description: string;
  meta: string;
  Icon: ComponentType<IconProps>;
  tone: "gold" | "blue" | "green" | "teal";
};

type FlashCard = {
  id: string;
  eyebrow: string;
  title: string;
  body: string;
  action: string;
  Icon: ComponentType<IconProps>;
  tone: "gold" | "blue" | "green";
};

const services: Service[] = [
  {
    id: "identity",
    label: "Renew NIC",
    description: "Identity services",
    meta: "6 min",
    Icon: IdentificationCard,
    tone: "gold",
  },
  {
    id: "vehicle",
    label: "Revenue licence",
    description: "Vehicle services",
    meta: "Due soon",
    Icon: Car,
    tone: "blue",
  },
  {
    id: "health",
    label: "Clinic booking",
    description: "Health services",
    meta: "Open today",
    Icon: Heartbeat,
    tone: "green",
  },
  {
    id: "education",
    label: "Exam results",
    description: "Education",
    meta: "New",
    Icon: GraduationCap,
    tone: "teal",
  },
];

const notifications = [
  {
    id: "passport",
    title: "Passport appointment confirmed",
    detail: "Colombo office, 18 Jul at 9:30 AM",
    badge: "Today",
    Icon: CalendarCheck,
  },
  {
    id: "payment",
    title: "Payment receipt ready",
    detail: "Vehicle revenue licence receipt is available",
    badge: "New",
    Icon: Receipt,
  },
];

const flashCards: FlashCard[] = [
  {
    id: "birth-certificate",
    eyebrow: "Suggested next",
    title: "Apply for a birth certificate",
    body: "Most citizens finish this request in under 8 minutes.",
    action: "Start application",
    Icon: FileText,
    tone: "gold",
  },
  {
    id: "licence-reminder",
    eyebrow: "Reminder",
    title: "Revenue licence renewal due",
    body: "Renew before 24 July to avoid a late fee.",
    action: "Renew now",
    Icon: WarningCircle,
    tone: "blue",
  },
  {
    id: "help",
    eyebrow: "Support",
    title: "Need help in Sinhala or Tamil?",
    body: "Ask for guidance before starting a service.",
    action: "Get help",
    Icon: Lifebuoy,
    tone: "green",
  },
];

const navItems = [
  { id: "home", label: "Home", Icon: House },
  { id: "services", label: "Services", Icon: SquaresFour },
  { id: "updates", label: "Updates", Icon: Bell },
  { id: "help", label: "Help", Icon: ChatCircleText },
  { id: "profile", label: "Profile", Icon: UserCircle },
];

const toneClasses: Record<Service["tone"], string> = {
  gold: "bg-[var(--gold-100)] text-[var(--gold-900)] ring-[var(--gold-300)]",
  blue: "bg-[var(--blue-100)] text-[var(--blue-900)] ring-[var(--blue-300)]",
  green: "bg-[var(--green-100)] text-[var(--green-800)] ring-[var(--green-300)]",
  teal: "bg-[var(--teal-100)] text-[var(--teal-800)] ring-[var(--teal-300)]",
};

const flashToneClasses: Record<FlashCard["tone"], string> = {
  gold: "border-[var(--gold-300)] bg-[var(--gold-50)]",
  blue: "border-[var(--blue-100)] bg-[#F7FAFF]",
  green: "border-[var(--green-100)] bg-[#F7FCFA]",
};

export function SewaHomeMockup() {
  const [query, setQuery] = useState("");
  const [selectedService, setSelectedService] = useState(services[0]);
  const [selectedFlash, setSelectedFlash] = useState(flashCards[0]);
  const [activeNav, setActiveNav] = useState("home");
  const [readNotifications, setReadNotifications] = useState<string[]>([]);

  const filteredServices = useMemo(() => {
    const normalized = query.trim().toLowerCase();
    if (!normalized) return services;
    return services.filter((service) => {
      const haystack = `${service.label} ${service.description}`.toLowerCase();
      return haystack.includes(normalized);
    });
  }, [query]);

  function toggleNotification(id: string) {
    setReadNotifications((current) =>
      current.includes(id) ? current.filter((item) => item !== id) : [...current, id],
    );
  }

  return (
    <div className="bg-[var(--color-surface-page)]">
      <section className="mx-auto flex min-h-[calc(100vh-140px)] max-w-7xl items-center justify-center px-4 py-8 sm:px-6 lg:px-8">
        <div className="grid w-full gap-8 lg:grid-cols-[420px_1fr] lg:items-center">
          <div className="mx-auto w-full max-w-[420px]">
            <div className="rounded-[32px] border border-[var(--color-border-decorative)] bg-[var(--neutral-900)] p-2 shadow-[var(--shadow-2xl)]">
              <div className="relative h-[812px] overflow-hidden rounded-[26px] bg-[var(--color-surface-page)] text-[var(--color-text-primary)]">
                <div className="absolute inset-x-0 top-0 z-20 flex items-center justify-between bg-[var(--color-surface-page)] px-5 pb-3 pt-3">
                  <span className="text-xs font-semibold">9:41</span>
                  <div className="h-5 w-24 rounded-full bg-[var(--neutral-900)]" aria-hidden="true" />
                  <span className="text-xs font-semibold">100%</span>
                </div>

                <div className="h-full overflow-y-auto pb-28 pt-12">
                  <header className="px-5 pt-4">
                    <div className="flex items-center justify-between">
                      <div className="flex items-center gap-3">
                        <span className="flex h-11 w-11 items-center justify-center rounded-[var(--radius-lg)] bg-[var(--color-surface-masthead)]">
                          <Image src="/slds-logo.svg" alt="" width={24} height={29} priority />
                        </span>
                        <span>
                          <span className="block text-xs font-medium text-[var(--color-text-secondary)]">
                            Good morning
                          </span>
                          <span className="block text-lg font-bold leading-6">Nadeesha</span>
                        </span>
                      </div>
                      <button
                        type="button"
                        aria-label="Open notifications"
                        className="relative flex h-11 w-11 items-center justify-center rounded-full border border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] text-[var(--color-icon-primary)] shadow-[var(--shadow-sm)] transition hover:bg-[var(--color-surface-hover)]"
                        onClick={() => setActiveNav("updates")}
                      >
                        <Bell size={21} weight="bold" />
                        <span className="absolute right-2.5 top-2.5 h-2.5 w-2.5 rounded-full bg-[var(--red-600)] ring-2 ring-[var(--color-surface-card)]" />
                      </button>
                    </div>

                    <div className="mt-5 rounded-[22px] bg-[var(--color-surface-masthead)] p-5 text-[var(--color-text-inverse)] shadow-[var(--shadow-lg)]">
                      <div className="flex items-start justify-between gap-4">
                        <div>
                          <p className="text-sm text-[var(--neutral-300)]">Your services, one place</p>
                          <h1 className="mt-1 text-2xl font-bold leading-8">What do you need today?</h1>
                        </div>
                        <span className="rounded-full bg-[var(--gold-500)] px-3 py-1 text-xs font-semibold text-[var(--neutral-900)]">
                          Sewa
                        </span>
                      </div>
                      <div className="mt-5 flex items-center gap-2 text-sm text-[var(--neutral-200)]">
                        <MapPin size={18} weight="bold" />
                        Colombo District
                      </div>
                    </div>
                  </header>

                  <main className="px-5">
                    <section className="mt-5">
                      <label className="sr-only" htmlFor="sewa-search">
                        Search services
                      </label>
                      <div className="flex h-14 items-center gap-3 rounded-[var(--radius-xl)] border border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] px-4 shadow-[var(--shadow-sm)] focus-within:border-[var(--color-border-focus)] focus-within:ring-2 focus-within:ring-[var(--gold-200)]">
                        <MagnifyingGlass size={21} weight="bold" className="text-[var(--color-icon-secondary)]" />
                        <input
                          id="sewa-search"
                          value={query}
                          onChange={(event) => setQuery(event.target.value)}
                          placeholder="Search services, forms, payments"
                          className="min-w-0 flex-1 bg-transparent text-sm font-medium text-[var(--color-text-primary)] outline-none placeholder:text-[var(--color-text-tertiary)]"
                        />
                      </div>
                    </section>

                    <section className="mt-6" aria-labelledby="quick-links-title">
                      <div className="flex items-center justify-between">
                        <h2 id="quick-links-title" className="text-base font-bold">
                          Quick links
                        </h2>
                        <button
                          type="button"
                          className="rounded-full px-2 py-1 text-xs font-semibold text-[var(--color-icon-action)] transition hover:bg-[var(--gold-50)]"
                        >
                          View all
                        </button>
                      </div>

                      <div className="mt-3 grid grid-cols-2 gap-3">
                        {filteredServices.map((service) => (
                          <button
                            key={service.id}
                            type="button"
                            aria-pressed={selectedService.id === service.id}
                            onClick={() => setSelectedService(service)}
                            className={`min-h-[138px] rounded-[var(--radius-xl)] border bg-[var(--color-surface-card)] p-4 text-left shadow-[var(--shadow-sm)] transition hover:-translate-y-0.5 hover:shadow-[var(--shadow-md)] ${
                              selectedService.id === service.id
                                ? "border-[var(--gold-500)] ring-2 ring-[var(--gold-200)]"
                                : "border-[var(--color-border-decorative)]"
                            }`}
                          >
                            <span
                              className={`flex h-11 w-11 items-center justify-center rounded-[var(--radius-lg)] ring-1 ${toneClasses[service.tone]}`}
                            >
                              <service.Icon size={23} weight="bold" />
                            </span>
                            <span className="mt-4 block text-sm font-bold leading-5">{service.label}</span>
                            <span className="mt-1 block text-xs leading-4 text-[var(--color-text-secondary)]">
                              {service.description}
                            </span>
                            <span className="mt-3 inline-flex items-center gap-1 text-xs font-semibold text-[var(--color-icon-action)]">
                              {service.meta}
                              <CaretRight size={13} weight="bold" />
                            </span>
                          </button>
                        ))}
                      </div>
                    </section>

                    <section className="mt-5 rounded-[var(--radius-xl)] border border-[var(--gold-200)] bg-[var(--gold-50)] p-4">
                      <div className="flex items-start gap-3">
                        <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-[var(--gold-500)] text-[var(--neutral-900)]">
                          <CheckCircle size={22} weight="bold" />
                        </span>
                        <div className="min-w-0">
                          <p className="text-sm font-bold">{selectedService.label}</p>
                          <p className="mt-1 text-xs leading-5 text-[var(--color-text-secondary)]">
                            Opens {selectedService.description.toLowerCase()} directly with saved profile details.
                          </p>
                        </div>
                      </div>
                    </section>

                    <section className="mt-6" aria-labelledby="notifications-title">
                      <div className="flex items-center justify-between">
                        <h2 id="notifications-title" className="text-base font-bold">
                          Notifications
                        </h2>
                        <span className="text-xs font-semibold text-[var(--color-text-tertiary)]">
                          {notifications.length - readNotifications.length} unread
                        </span>
                      </div>

                      <div className="mt-3 space-y-3">
                        {notifications.map((item) => {
                          const isRead = readNotifications.includes(item.id);
                          return (
                            <button
                              key={item.id}
                              type="button"
                              onClick={() => toggleNotification(item.id)}
                              className={`flex w-full items-start gap-3 rounded-[var(--radius-xl)] border p-4 text-left shadow-[var(--shadow-sm)] transition hover:bg-[var(--color-surface-hover)] ${
                                isRead
                                  ? "border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] opacity-70"
                                  : "border-[var(--blue-100)] bg-[#F7FAFF]"
                              }`}
                            >
                              <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-[var(--blue-100)] text-[var(--blue-900)]">
                                <item.Icon size={21} weight="bold" />
                              </span>
                              <span className="min-w-0 flex-1">
                                <span className="flex items-center justify-between gap-2">
                                  <span className="truncate text-sm font-bold">{item.title}</span>
                                  <span className="rounded-full bg-[var(--color-surface-card)] px-2 py-1 text-[10px] font-bold text-[var(--blue-900)]">
                                    {isRead ? "Read" : item.badge}
                                  </span>
                                </span>
                                <span className="mt-1 block text-xs leading-5 text-[var(--color-text-secondary)]">
                                  {item.detail}
                                </span>
                              </span>
                            </button>
                          );
                        })}
                      </div>
                    </section>

                    <section className="mt-6" aria-labelledby="flash-cards-title">
                      <div className="flex items-center justify-between">
                        <h2 id="flash-cards-title" className="text-base font-bold">
                          For you
                        </h2>
                        <span className="text-xs font-semibold text-[var(--color-text-tertiary)]">
                          {flashCards.findIndex((card) => card.id === selectedFlash.id) + 1}/{flashCards.length}
                        </span>
                      </div>

                      <div className="mt-3 flex snap-x gap-3 overflow-x-auto pb-2">
                        {flashCards.map((card) => (
                          <button
                            key={card.id}
                            type="button"
                            onClick={() => setSelectedFlash(card)}
                            className={`min-w-[290px] snap-start rounded-[22px] border p-5 text-left shadow-[var(--shadow-sm)] transition hover:-translate-y-0.5 hover:shadow-[var(--shadow-md)] ${
                              flashToneClasses[card.tone]
                            } ${
                              selectedFlash.id === card.id
                                ? "ring-2 ring-[var(--gold-300)]"
                                : "ring-0"
                            }`}
                          >
                            <span className="flex items-center justify-between gap-3">
                              <span className="rounded-full bg-[var(--color-surface-card)] px-3 py-1 text-xs font-bold text-[var(--color-icon-action)]">
                                {card.eyebrow}
                              </span>
                              <span className="flex h-11 w-11 items-center justify-center rounded-full bg-[var(--color-surface-card)] text-[var(--color-icon-primary)]">
                                <card.Icon size={23} weight="bold" />
                              </span>
                            </span>
                            <span className="mt-5 block text-lg font-bold leading-6">{card.title}</span>
                            <span className="mt-2 block text-sm leading-6 text-[var(--color-text-secondary)]">
                              {card.body}
                            </span>
                            <span className="mt-5 inline-flex items-center gap-2 text-sm font-bold text-[var(--color-icon-action)]">
                              {card.action}
                              <CaretRight size={16} weight="bold" />
                            </span>
                          </button>
                        ))}
                      </div>
                    </section>
                  </main>
                </div>

                <nav
                  aria-label="Sewa primary"
                  className="absolute inset-x-0 bottom-0 z-20 border-t border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] px-3 pb-4 pt-2 shadow-[0_-8px_24px_rgba(17,17,17,0.08)]"
                >
                  <div className="grid grid-cols-5 gap-1">
                    {navItems.map((item) => {
                      const isActive = activeNav === item.id;
                      return (
                        <button
                          key={item.id}
                          type="button"
                          aria-pressed={isActive}
                          onClick={() => setActiveNav(item.id)}
                          className={`flex min-h-14 flex-col items-center justify-center gap-1 rounded-[var(--radius-lg)] text-[11px] font-semibold transition ${
                            isActive
                              ? "bg-[var(--gold-100)] text-[var(--color-icon-action)]"
                              : "text-[var(--color-text-tertiary)] hover:bg-[var(--color-surface-hover)] hover:text-[var(--color-text-primary)]"
                          }`}
                        >
                          <item.Icon size={22} weight={isActive ? "fill" : "bold"} />
                          <span>{item.label}</span>
                        </button>
                      );
                    })}
                  </div>
                </nav>
              </div>
            </div>
          </div>

          <aside className="mx-auto w-full max-w-xl lg:mx-0">
            <p className="text-xs font-bold uppercase tracking-[0.18em] text-[var(--color-icon-action)]">
              Sewa app mockup
            </p>
            <h1 className="mt-3 text-3xl font-bold leading-tight text-[var(--color-text-primary)] sm:text-4xl">
              Home screen structured from the supplied flow
            </h1>
            <p className="mt-4 max-w-lg text-sm leading-7 text-[var(--color-text-secondary)]">
              The prototype maps the sketch into a phone-first screen: greeting banner, search, quick service
              entry, notifications, flash cards, and bottom navigation.
            </p>

            <div className="mt-6 rounded-[var(--radius-xl)] border border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] p-5 shadow-[var(--shadow-sm)]">
              <div className="flex items-start gap-3">
                <span className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-[var(--gold-100)] text-[var(--gold-900)]">
                  <ShieldCheck size={23} weight="bold" />
                </span>
                <div>
                  <h2 className="font-bold text-[var(--color-text-primary)]">Current interaction state</h2>
                  <dl className="mt-3 grid gap-3 text-sm">
                    <div>
                      <dt className="text-xs font-semibold uppercase tracking-wide text-[var(--color-text-tertiary)]">
                        Direct service
                      </dt>
                      <dd className="mt-1 font-semibold text-[var(--color-text-primary)]">
                        {selectedService.label}
                      </dd>
                    </div>
                    <div>
                      <dt className="text-xs font-semibold uppercase tracking-wide text-[var(--color-text-tertiary)]">
                        Flash card
                      </dt>
                      <dd className="mt-1 font-semibold text-[var(--color-text-primary)]">
                        {selectedFlash.title}
                      </dd>
                    </div>
                    <div>
                      <dt className="text-xs font-semibold uppercase tracking-wide text-[var(--color-text-tertiary)]">
                        Bottom tab
                      </dt>
                      <dd className="mt-1 font-semibold capitalize text-[var(--color-text-primary)]">
                        {activeNav}
                      </dd>
                    </div>
                  </dl>
                </div>
              </div>
            </div>

            <div className="mt-4 rounded-[var(--radius-xl)] border border-[var(--color-border-decorative)] bg-[var(--color-surface-section-alt)] p-5">
              <h2 className="font-bold text-[var(--color-text-primary)]">Flow coverage</h2>
              <ul className="mt-3 space-y-2 text-sm leading-6 text-[var(--color-text-secondary)]">
                <li>Greeting banner anchors the home context.</li>
                <li>Search filters service shortcuts in place.</li>
                <li>Quick links expose direct service entry.</li>
                <li>Notifications can be marked read.</li>
                <li>Flash cards switch featured reminders and promotions.</li>
                <li>Bottom navigation changes the active app area.</li>
              </ul>
            </div>
          </aside>
        </div>
      </section>
    </div>
  );
}
