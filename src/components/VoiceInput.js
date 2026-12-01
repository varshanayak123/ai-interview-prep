"use client";

import { useEffect, useRef, useState } from "react";

const ACCENTS = [
  { value: "en-US", label: "English (US)" },
  { value: "en-GB", label: "English (UK)" },
  { value: "en-IN", label: "English (India)" },
];

const ERROR_MESSAGES = {
  "not-allowed":
    "Microphone access is blocked. Allow it in your browser's address bar, or type your answer instead.",
  "service-not-allowed":
    "Voice input is not allowed in this browser. Please type your answer instead.",
  "audio-capture":
    "No microphone was found. Check that one is connected, or type your answer instead.",
  network:
    "The speech service could not be reached. Check your internet connection, or type your answer instead.",
};

export default function VoiceInput({ onFinalText, disabled }) {
  const [supported, setSupported] = useState(null); // null = still checking
  const [listening, setListening] = useState(false);
  const [interim, setInterim] = useState("");
  const [error, setError] = useState("");
  const [lang, setLang] = useState("en-US");

  const recognitionRef = useRef(null);
  const wantListeningRef = useRef(false); // true while the user wants the mic on
  const disabledRef = useRef(disabled);
  const onFinalTextRef = useRef(onFinalText);

  // Keep refs pointing at the newest values
  useEffect(() => {
    disabledRef.current = disabled;
    onFinalTextRef.current = onFinalText;
  });

  // Check browser support once, and clean up when the question changes
  useEffect(() => {
    setSupported(
      Boolean(window.SpeechRecognition || window.webkitSpeechRecognition)
    );
    return () => {
      wantListeningRef.current = false;
      recognitionRef.current?.abort();
    };
  }, []);

  // Stop the mic as soon as the answer is being submitted
  useEffect(() => {
    if (disabled && wantListeningRef.current) {
      wantListeningRef.current = false;
      recognitionRef.current?.stop();
      setListening(false);
    }
  }, [disabled]);

  function start() {
    const SpeechRecognition =
      window.SpeechRecognition || window.webkitSpeechRecognition;
    if (!SpeechRecognition) return;

    setError("");
    const recognition = new SpeechRecognition();
    recognition.lang = lang;
    recognition.continuous = true;
    recognition.interimResults = true;

    recognition.onresult = (event) => {
      if (disabledRef.current) return;
      let finalText = "";
      let interimText = "";
      for (let i = event.resultIndex; i < event.results.length; i++) {
        const transcript = event.results[i][0].transcript;
        if (event.results[i].isFinal) finalText += transcript;
        else interimText += transcript;
      }
      if (finalText.trim()) onFinalTextRef.current(finalText.trim());
      setInterim(interimText);
    };

    recognition.onerror = (event) => {
      if (event.error === "no-speech" || event.error === "aborted") return;
      wantListeningRef.current = false;
      setError(
        ERROR_MESSAGES[event.error] || `Voice input stopped (${event.error}).`
      );
    };

    // Browsers stop listening after a pause, so restart while the user wants it
    recognition.onend = () => {
      setInterim("");
      if (wantListeningRef.current && !disabledRef.current) {
        try {
          recognition.start();
          return;
        } catch {
          // fall through and stop
        }
      }
      wantListeningRef.current = false;
      setListening(false);
    };

    recognitionRef.current = recognition;
    wantListeningRef.current = true;
    try {
      recognition.start();
      setListening(true);
    } catch {
      wantListeningRef.current = false;
      setError("Could not start the microphone. Please try again.");
    }
  }

  function stop() {
    wantListeningRef.current = false;
    recognitionRef.current?.stop();
    setListening(false);
  }

  if (supported === null) return null;

  if (!supported) {
    return (
      <p className="mt-4 rounded-lg bg-slate-50 p-3 text-sm text-slate-500">
        Voice answers are not supported in this browser. Use Google Chrome to
        speak your answer, or type it below.
      </p>
    );
  }

  return (
    <div className="mt-4 rounded-lg border border-slate-200 bg-slate-50 p-3">
      <div className="flex flex-wrap items-center gap-3">
        <button
          type="button"
          onClick={listening ? stop : start}
          disabled={disabled}
          className={`rounded-lg px-4 py-2 text-sm font-semibold text-white disabled:opacity-50 ${
            listening
              ? "bg-red-600 hover:bg-red-700"
              : "bg-indigo-600 hover:bg-indigo-700"
          }`}
        >
          {listening ? "⏹ Stop recording" : "🎤 Speak your answer"}
        </button>

        <select
          value={lang}
          onChange={(e) => setLang(e.target.value)}
          disabled={listening || disabled}
          className="rounded-lg border border-slate-300 bg-white px-2 py-2 text-sm disabled:opacity-50"
          aria-label="Speech language"
        >
          {ACCENTS.map((a) => (
            <option key={a.value} value={a.value}>
              {a.label}
            </option>
          ))}
        </select>

        {listening && (
          <span className="flex items-center gap-2 text-sm text-red-600">
            <span className="h-2 w-2 animate-pulse rounded-full bg-red-600" />
            Listening...
          </span>
        )}
      </div>

      {interim && <p className="mt-2 text-sm italic text-slate-500">{interim}</p>}
      {error && <p className="mt-2 text-sm text-red-600">{error}</p>}

      <p className="mt-2 text-xs text-slate-500">
        Your speech appears in the answer box below. Review and edit it before
        you submit.
      </p>
    </div>
  );
}