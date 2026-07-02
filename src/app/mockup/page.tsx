import type { Metadata } from "next";
import { SewaHomeMockup } from "./SewaHomeMockup";

export const metadata: Metadata = {
  title: "Sewa Home Mockup",
  description: "Interactive mobile home screen mockup for the Sewa app.",
};

export default function MockupPage() {
  return <SewaHomeMockup />;
}
