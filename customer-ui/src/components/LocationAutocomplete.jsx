import { useEffect, useRef, useState } from "react";
import { searchLocations } from "../services/locationApi";

function LocationAutocomplete({ placeholder, value, onSelect }) {
  const [searchText, setSearchText] = useState(value?.name || "");
  const [suggestions, setSuggestions] = useState([]);
  const [loading, setLoading] = useState(false);
  const [showDropdown, setShowDropdown] = useState(false);

  const debounceRef = useRef(null);
  const wrapperRef = useRef(null);

  // Prevent searching immediately after selecting a location
  const skipNextSearch = useRef(false);

  useEffect(() => {
    setSearchText(value?.name || "");
  }, [value]);

  useEffect(() => {
    const handleClickOutside = (event) => {
      if (wrapperRef.current && !wrapperRef.current.contains(event.target)) {
        setShowDropdown(false);
      }
    };

    document.addEventListener("mousedown", handleClickOutside);

    return () => {
      document.removeEventListener("mousedown", handleClickOutside);
    };
  }, []);

  useEffect(() => {
    if (skipNextSearch.current) {
      skipNextSearch.current = false;
      return;
    }

    if (debounceRef.current) {
      clearTimeout(debounceRef.current);
    }

    if (searchText.trim().length < 3) {
      setSuggestions([]);
      setShowDropdown(false);
      return;
    }

    debounceRef.current = setTimeout(async () => {
      setLoading(true);

      const results = await searchLocations(searchText);

      setSuggestions(results);
      setShowDropdown(results.length > 0);

      setLoading(false);
    }, 200);

    return () => clearTimeout(debounceRef.current);
  }, [searchText]);

  const handleSelect = (location) => {
    skipNextSearch.current = true;

    setSearchText(location.name);
    setSuggestions([]);
    setShowDropdown(false);

    onSelect(location);
  };

  return (
    <div ref={wrapperRef} className="location-autocomplete">
      <input
        type="text"
        placeholder={placeholder}
        value={searchText}
        onChange={(e) => {
          setSearchText(e.target.value);
          onSelect(null);
        }}
        onFocus={() => {
          if (suggestions.length > 0) {
            setShowDropdown(true);
          }
        }}
      />

      {loading && <div className="location-loading">Searching...</div>}

      {showDropdown && suggestions.length > 0 && (
        <div className="location-dropdown">
          {suggestions.map((location) => (
            <div
              key={location.id}
              className="location-item"
              onClick={() => handleSelect(location)}
            >
              <div className="location-name">{location.name}</div>

              <div className="location-subtitle">
                {location.city}
                {location.state ? `, ${location.state}` : ""}
              </div>
            </div>
          ))}
        </div>
      )}

      {!loading &&
        showDropdown &&
        searchText.trim().length >= 3 &&
        suggestions.length === 0 && (
          <div className="location-dropdown">
            <div className="location-empty">No locations found</div>
          </div>
        )}
    </div>
  );
}

export default LocationAutocomplete;
