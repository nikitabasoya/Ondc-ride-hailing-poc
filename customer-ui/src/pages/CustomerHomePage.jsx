import { useEffect, useState } from "react";
import "../styles/customer.css";

import SearchForm from "../components/SearchForm";
import JourneyCard from "../components/JourneyCard";
import JourneyProgress from "../components/JourneyProgress";
import RideLifecycle from "../components/RideLifecycle";
import OfferCard from "../components/OfferCard";

import {
  searchRide,
  getJourney,
  getJourneyEvents,
  getOffer,
  selectOffer,
  confirmRide,
} from "../services/customerApi";

function CustomerHomePage() {
  const [journeyId, setJourneyId] = useState(null);
  const [journey, setJourney] = useState(null);
  const [events, setEvents] = useState([]);
  const [offer, setOffer] = useState(null);
  const [loading, setLoading] = useState(false);

  useEffect(() => {
    document.title = "User Portal";
  }, []);

  useEffect(() => {
    if (!journeyId) return;

    loadJourney();

    const interval = setInterval(loadJourney, 2000);

    return () => clearInterval(interval);
  }, [journeyId]);

  const handleSearchRide = async ({ pickup, destination }) => {
    try {
      setLoading(true);

      setJourney(null);
      setEvents([]);
      setOffer(null);

      const response = await searchRide(pickup.name, destination.name);

      setJourneyId(response.message.journeyId);
    } catch (error) {
      console.error(error);
    } finally {
      setLoading(false);
    }
  };

  const loadJourney = async () => {
    if (!journeyId) return;

    try {
      const journeyData = await getJourney(journeyId);
      setJourney(journeyData);

      const eventData = await getJourneyEvents(journeyId);
      setEvents(eventData.events);

      try {
        const offerData = await getOffer(journeyId);
        setOffer(offerData);
      } catch {
        setOffer(null);
      }
    } catch (error) {
      console.error(error);
    }
  };

  const handleSelectOffer = async () => {
    try {
      await selectOffer(journeyId);
      await loadJourney();
    } catch (error) {
      console.error(error);
    }
  };

  const handleConfirmRide = async () => {
    try {
      await confirmRide(journeyId);
      await loadJourney();
    } catch (error) {
      console.error(error);
    }
  };

  const state = journey?.responseState;

  return (
    <div className="dashboard">
      <div className="main-layout">
        <JourneyProgress events={events} />

        <div className="dashboard-content">
          <header className="topbar">
            <h2>🚖 ONDC Ride</h2>

            <div className="profile">👤 Nikita Basoya</div>
          </header>

          <section className="content-section">
            <div className="hero-card">
              <div
                style={{
                  display: "flex",
                  justifyContent: "space-between",
                  alignItems: "center",
                  marginBottom: "25px",
                }}
              >
                <div>
                  <h1
                    style={{
                      fontSize: "42px",
                      lineHeight: "1.2",
                      whiteSpace: "nowrap",
                    }}
                  >
                    Welcome back, Nikita 👋
                  </h1>

                  <p>Ready for your next ride?</p>
                </div>

                <div style={{ textAlign: "right" }}>
                  <h3>Premium Customer</h3>

                  <p>ONDC Mobility Network</p>
                </div>
              </div>

              <SearchForm loading={loading} onSearch={handleSearchRide} />
            </div>
          </section>

          {journey && (
            <>
              <JourneyCard journey={journey} offer={offer} />

              <RideLifecycle state={state} />

              {(state === "OfferReceived" || state === "OfferSelected") && (
                <OfferCard
                  offer={offer}
                  state={state}
                  onSelectOffer={handleSelectOffer}
                  onConfirmRide={handleConfirmRide}
                />
              )}
            </>
          )}
        </div>
      </div>
    </div>
  );
}

export default CustomerHomePage;
