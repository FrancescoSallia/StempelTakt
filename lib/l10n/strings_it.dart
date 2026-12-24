import '../core/formatters.dart';
import '../core/models.dart';
import '../core/voice_parser.dart';
import 'app_strings.dart';

/// Italienische Texte.
class StringsIt extends AppStrings {
  @override
  String get eraseAll => 'Elimina tutti i dati';
  @override
  String get eraseWord => 'ELIMINA';
  @override
  String get eraseWarning =>
      'Verranno eliminati anche i dati e i timer attivi del team. Eliminerai definitivamente i turni salvati, il turno in corso, il profilo, le impostazioni e i consensi. La configurazione ripartirà. I PDF già esportati resteranno disponibili.';
  @override
  String get erasePrompt => 'Digita ELIMINA per confermare';
  @override
  String get pickMonth => 'Scegli mese e anno';
  @override
  String get sharePdf => 'Condividi o salva PDF';

  @override
  String companyExample(String name) =>
      'Oggi da $name dalle 9 alle 17, di cui due ore di straordinario';
  @override
  String get companyLabel => 'Azienda';
  @override
  String get companyHelp =>
      'Se lavori per più aziende, scegli l’azienda prima del turno o pronunciane il nome. Nei resoconti puoi esportare un PDF per azienda. Rimuoverla non modifica i turni passati.';
  @override
  String get addCompany => 'Aggiungi azienda';
  @override
  String get removeCompany => 'Rimuovi dall’elenco';
  @override
  String get noCompany => 'Senza azienda';
  @override
  String get allCompanies => 'Tutte le aziende';
  @override
  String get duplicateCompany => 'Azienda già presente.';

  const StringsIt();

  @override
  AppLanguage get language => AppLanguage.it;

  // General
  @override
  String get profileSaveFailed => 'Salvataggio non riuscito. Riprova.';
  @override
  String get setupTitle => 'Configurazione';
  @override
  String get profileTitle => 'Profilo di lavoro';
  @override
  String get setupHelp =>
      'Puoi modificare questi dati nelle impostazioni. Tocca il mese nel calendario per cambiare anno. Nelle impostazioni puoi anche cancellare i dati con una conferma scritta.';
  @override
  String get profileDetails => 'Nome e paga oraria';
  @override
  String get profileName => 'Nome nel PDF (facoltativo)';
  @override
  String get profileRate => 'Paga oraria';
  @override
  String rateExample(String amount, int digits) => 'Digita $digits per ottenere $amount.';
  @override
  String get currencyLabel => 'Valuta';
  @override
  String get currencyHelp =>
      'La valuta cambia solo per i nuovi turni. Controlla la paga oraria. Gli importi non vengono convertiti.';
  @override
  String get historyHelp =>
      'La paga oraria e la valuta vengono salvate all’inizio del turno o quando lo aggiungi. Le modifiche valgono solo per i nuovi turni.';
  @override
  String get sessionHelp =>
      'Usa Pausa e Riprendi per registrare le pause. Inizio e pause restano salvati anche con l’app chiusa.';
  @override
  String get regularTime => 'Ore ordinarie';
  @override
  String get overtimeLabel => 'Di cui straordinari';
  @override
  String get overtimeInput => 'Straordinari (es. 2 o 1:30)';
  @override
  String get overtimeHelp =>
      'Gli straordinari sono inclusi nelle ore lavorate e conteggiati una sola volta alla tariffa ordinaria. Indicali nel turno o a voce.';
  @override
  String get invalidOvertime => 'Gli straordinari non possono superare la durata del turno.';
  @override
  String currencyName(AppCurrency currency) => switch (currency) {
        AppCurrency.eur => 'Euro',
        AppCurrency.chf => 'Franco svizzero',
        AppCurrency.usd => 'Dollaro statunitense',
        AppCurrency.gbp => 'Sterlina britannica',
        AppCurrency.aed => 'Dirham degli Emirati Arabi Uniti',
        AppCurrency.aud => 'Dollaro australiano',
        AppCurrency.brl => 'Real brasiliano',
        AppCurrency.cad => 'Dollaro canadese',
        AppCurrency.cny => 'Yuan cinese',
        AppCurrency.czk => 'Corona ceca',
        AppCurrency.dkk => 'Corona danese',
        AppCurrency.huf => 'Fiorino ungherese',
        AppCurrency.inr => 'Rupia indiana',
        AppCurrency.jpy => 'Yen giapponese',
        AppCurrency.krw => 'Won sudcoreano',
        AppCurrency.kwd => 'Dinaro kuwaitiano',
        AppCurrency.mad => 'Dirham marocchino',
        AppCurrency.mxn => 'Peso messicano',
        AppCurrency.nok => 'Corona norvegese',
        AppCurrency.nzd => 'Dollaro neozelandese',
        AppCurrency.pln => 'Złoty polacco',
        AppCurrency.ron => 'Leu rumeno',
        AppCurrency.rsd => 'Dinaro serbo',
        AppCurrency.sar => 'Riyal saudita',
        AppCurrency.sek => 'Corona svedese',
        AppCurrency.sgd => 'Dollaro di Singapore',
        AppCurrency.thb => 'Baht thailandese',
        AppCurrency.lira => 'Lira turca',
        AppCurrency.uah => 'Grivnia ucraina',
        AppCurrency.zar => 'Rand sudafricano',
      };
  @override
  String get rateTypeHelp =>
      'Questa indicazione compare nel PDF. Non vengono calcolate imposte o trattenute.';
  @override
  String get categoryTitle => 'Tipi di turno';
  @override
  String get categoryHelp =>
      'Mantieni attivo almeno un tipo di turno. Le registrazioni precedenti restano invariate.';
  @override
  String get newCategory => 'Nuovo tipo di turno';
  @override
  String get duplicateCategory => 'Nome già in uso';
  @override
  String get addCategory => 'Aggiungi';
  @override
  String get profileEdit => 'Modifica profilo e aziende';
  @override
  String get pdfColNote => 'Nota';

  @override
  String get appTagline => 'Registra facilmente le ore di lavoro';
  @override
  String get loading => 'Caricamento…';
  @override
  String get save => 'Salva';
  @override
  String get cancel => 'Annulla';
  @override
  String get delete => 'Elimina';
  @override
  String get edit => 'Modifica';
  @override
  String get close => 'Chiudi';
  @override
  String get next => 'Avanti';
  @override
  String get back => 'Indietro';
  @override
  String get skip => 'Salta';
  @override
  String get finish => 'Fine';
  @override
  String get ok => 'OK';
  @override
  String get today => 'Oggi';
  @override
  String get errorGeneric => 'Si è verificato un errore. Riprova.';

  // Navigation
  @override
  String get navPunch => 'Timbra';
  @override
  String get navCalendar => 'Calendario';
  @override
  String get navAnalytics => 'Resoconti';
  @override
  String get navSettings => 'Impostazioni';

  // Date & time
  static const _weekdays = ['Lun', 'Mar', 'Mer', 'Gio', 'Ven', 'Sab', 'Dom'];
  static const _months = [
    'Gennaio',
    'Febbraio',
    'Marzo',
    'Aprile',
    'Maggio',
    'Giugno',
    'Luglio',
    'Agosto',
    'Settembre',
    'Ottobre',
    'Novembre',
    'Dicembre',
  ];

  @override
  String weekdayShort(int weekday) => _weekdays[(weekday - 1) % 7];
  @override
  String monthName(int month) => _months[(month - 1) % 12];
  @override
  String formatDate(DateTime d) => '${weekdayShort(d.weekday)} ${d.day}/${d.month}/${d.year}';
  @override
  String formatDateTime(DateTime d) => '${d.day}/${d.month}/${d.year}, ${formatTimeHm(d)}';

  // Enums
  @override
  String categoryLabel(ShiftCategory c) => switch (c) {
        ShiftCategory.regular => 'Turno ordinario',
        ShiftCategory.early => 'Mattina',
        ShiftCategory.late => 'Pomeriggio',
        ShiftCategory.night => 'Notte',
        ShiftCategory.overtime => 'Straordinari',
        ShiftCategory.project => 'Progetto',
        _ => c.label,
      };
  @override
  String sourceLabel(ShiftSource s) => switch (s) {
        ShiftSource.punch => 'Timbratura',
        ShiftSource.manual => 'Manuale',
        ShiftSource.voice => 'Voce',
      };
  @override
  String periodKindLabel(PeriodKind k) => switch (k) {
        PeriodKind.week => 'Settimana',
        PeriodKind.day => 'Giorno',
        PeriodKind.month => 'Mese',
        PeriodKind.year => 'Anno',
        PeriodKind.range => 'Periodo',
      };
  @override
  String roundingModeLabel(RoundingMode m) => switch (m) {
        RoundingMode.none => 'Al minuto',
        RoundingMode.threshold => 'Con soglia',
        RoundingMode.up => 'Sempre per eccesso',
        RoundingMode.down => 'Sempre per difetto',
      };
  @override
  String roundingModeDescription(RoundingMode m) => switch (m) {
        RoundingMode.none => 'Pagamento al minuto',
        RoundingMode.threshold => 'Arrotonda per eccesso dalla soglia scelta',
        RoundingMode.up => 'Conta ogni intervallo iniziato',
        RoundingMode.down => 'Conta solo gli intervalli completi',
      };
  @override
  String roundingOutcomeText(ShiftCalculation c) => switch (c.outcome) {
        RoundingOutcome.exact => 'Minuti effettivi (senza arrotondamento)',
        RoundingOutcome.roundedUp => 'Per eccesso a intervalli di ${c.intervalMinutes} min',
        RoundingOutcome.roundedDown => 'Per difetto a intervalli di ${c.intervalMinutes} min',
        RoundingOutcome.thresholdUp =>
          'Per eccesso da ${c.thresholdMinutes} min (intervalli di ${c.intervalMinutes} min)',
        RoundingOutcome.thresholdDown =>
          'Per difetto sotto ${c.thresholdMinutes} min (intervalli di ${c.intervalMinutes} min)',
      };
  @override
  String pdfRoundingDescription(RoundingSettings r) => switch (r.mode) {
        RoundingMode.none => 'Al minuto',
        RoundingMode.up => '${r.intervalMinutes} min (per eccesso)',
        RoundingMode.down => '${r.intervalMinutes} min (per difetto)',
        RoundingMode.threshold => '${r.intervalMinutes} min (soglia ${r.thresholdMinutes} min)',
      };
  @override
  String shiftsCount(int n) => n == 1 ? '1 turno' : '$n turni';
  @override
  String workedDaysInMonth(int n) =>
      n == 1 ? '1 giorno lavorato nel mese' : '$n giorni lavorati nel mese';

  // Punch
  @override
  String get punchStart => 'Inizia turno';
  @override
  String get punchStop => 'Termina turno';
  @override
  String punchRunningSince(String t) => 'In corso dalle $t';
  @override
  String get punchIdleHint => 'Tocca il timbro per iniziare il turno.';
  @override
  String get punchRunningHint => 'Tocca Pausa o termina il turno con il pulsante di timbratura.';
  @override
  String get punchTodayTitle => 'Oggi';
  @override
  String get punchMonthTitle => 'Questo mese';
  @override
  String get punchRecentTitle => 'Ultimi turni';
  @override
  String get punchNoShifts => 'Nessun turno registrato.';
  @override
  String get punchCategoryTitle => 'Tipo di turno';
  @override
  String get punchStartedMessage => 'Turno iniziato.';
  @override
  String punchSavedMessage(String e) => 'Turno salvato. $e';
  @override
  String get rawTime => 'Tempo effettivo';
  @override
  String get roundedTime => 'Ore arrotondate';
  @override
  String get earnings => 'Guadagno';
  @override
  String get addManually => 'Aggiungi a mano';
  @override
  String get voiceEntry => 'Inserisci a voce';

  // Editor
  @override
  String get editorAddTitle => 'Aggiungi turno';
  @override
  String get editorEditTitle => 'Modifica turno';
  @override
  String get editorDate => 'Data';
  @override
  String get editorStart => 'Inizio';
  @override
  String get editorEnd => 'Fine';
  @override
  String get editorCategory => 'Tipo di turno';
  @override
  String get editorNote => 'Nota (facoltativa)';
  @override
  String get editorNextDayHint => 'Il turno termina il giorno successivo.';
  @override
  String get editorIdenticalTimes => 'Inizio e fine devono essere diversi.';
  @override
  String get editorPreview => 'Calcolo';
  @override
  String get shiftSavedMessage => 'Turno salvato.';
  @override
  String get shiftDeletedMessage => 'Turno eliminato.';
  @override
  String get deleteTitle => 'Eliminare il turno?';
  @override
  String get deleteBody => 'Questa registrazione verrà eliminata definitivamente dal dispositivo.';

  // Calendar
  @override
  String get calendarTitle => 'Calendario';
  @override
  String get legendWorked => 'Lavorato';
  @override
  String get legendNoPunch => 'Non lavorato';
  @override
  String get legendToday => 'Oggi';
  @override
  String get calendarNoShifts => 'Nessun turno per questa data.';
  @override
  String get calendarAddForDay => 'Aggiungi turno per questo giorno';
  @override
  String get calendarPrevMonth => 'Mese precedente';
  @override
  String get calendarNextMonth => 'Mese successivo';

  // Reports
  @override
  String get analyticsTitle => 'Resoconti';
  @override
  String get pickDate => 'Scegli una data';
  @override
  String get pickRange => 'Scegli il periodo';
  @override
  String rangeLabel(String from, String to) => 'Dal $from al $to';
  @override
  String get exportPdf => 'Esporta in PDF';
  @override
  String get pdfFailedMessage => 'Esportazione PDF non riuscita.';
  @override
  String get analyticsNoShifts => 'Nessun turno nel periodo selezionato.';
  @override
  String get previousPeriod => 'Periodo precedente';
  @override
  String get nextPeriod => 'Periodo successivo';
  @override
  String get analyticsSummaryTitle => 'Riepilogo';

  // PDF
  @override
  String get pdfTitle => 'StempelTakt – Ore lavorate e guadagni';
  @override
  String get pdfPeriod => 'Periodo';
  @override
  String get pdfCreated => 'Creato il';
  @override
  String get pdfRate => 'Paga oraria';
  @override
  String get pdfRounding => 'Arrotondamento';
  @override
  String get pdfSummary => 'Riepilogo';
  @override
  String get pdfShifts => 'Dettaglio turni';
  @override
  String get pdfTotalEarnings => 'Guadagno totale';
  @override
  String get pdfColDate => 'Data';
  @override
  String get pdfColTime => 'Orario';
  @override
  String get pdfColCategory => 'Tipo di turno';
  @override
  String get pdfColHours => 'Ore';
  @override
  String get pdfColEarnings => 'Guadagno';
  @override
  String get pdfEmpty => 'Nessun turno nel periodo selezionato.';
  @override
  String get pdfFilePrefix => 'Resoconto';

  // Voice
  @override
  String get voiceTitle => 'Comandi vocali';
  @override
  String get voiceExample => 'Oggi dalle 9 alle 17, di cui due ore di straordinario';
  @override
  String get voiceIdleHint => 'Tocca il microfono e prova a dire';
  @override
  String get voiceListening => 'In ascolto…';
  @override
  String get voiceStartListening => 'Avvia registrazione';
  @override
  String get voiceStopListening => 'Ferma registrazione';
  @override
  String get voiceTypeHint => 'Oppure scrivi il comando qui';
  @override
  String get voiceInterpret => 'Interpreta comando';
  @override
  String get voiceHeard => 'Testo riconosciuto';
  @override
  String voiceDateLabel(VoiceDateKind kind, DateTime date) => switch (kind) {
        VoiceDateKind.today => 'Oggi',
        VoiceDateKind.yesterday => 'Ieri',
        VoiceDateKind.dayBeforeYesterday => 'L’altro ieri',
        VoiceDateKind.tomorrow => 'Domani',
        VoiceDateKind.explicit => formatDate(date),
      };
  @override
  String voiceRecognized(VoiceParseResult r) =>
      'Rilevato ${voiceDateLabel(r.dateKind, r.date)}, ${r.startHm} – ${r.endHm} (${categoryLabel(r.category)})';
  @override
  String voiceError(VoiceParseError e) => switch (e) {
        VoiceParseError.invalidOvertime => invalidOvertime,
        VoiceParseError.emptyInput => 'Nessuna voce rilevata. Riprova o aggiungi il turno a mano.',
        VoiceParseError.noTimeRange => 'Orario non riconosciuto. Prova con «$voiceExample».',
        VoiceParseError.invalidTime => 'Orario non valido. Controlla il comando.',
        VoiceParseError.identicalTimes => 'Inizio e fine coincidono. Controlla il comando.',
      };
  @override
  String get voiceUnavailable =>
      'Riconoscimento vocale non disponibile. Scrivi il comando o aggiungi il turno a mano.';
  @override
  String get voicePermissionDenied =>
      'Accesso al microfono negato. Scrivi il comando o aggiungi il turno a mano.';
  @override
  String get voiceEnterManually => 'Aggiungi a mano';
  @override
  String get voiceConfirm => 'Salva turno';
  @override
  String get micConsentTitle => 'Consentire l’uso del microfono?';
  @override
  String get micConsentBody =>
      'Il microfono viene usato solo quando avvii la registrazione. Il servizio vocale può inviare l’audio al fornitore del sistema operativo per elaborarlo. Puoi anche scrivere il comando o inserire i turni a mano.';
  @override
  String get micConsentAllow => 'Consenti';
  @override
  String get micConsentDeny => 'Non ora';

  // Settings
  @override
  String get settingsTitle => 'Impostazioni';
  @override
  String get languageSection => 'Lingua';
  @override
  String get languageHelp => 'La lingua cambia subito in tutta l’app.';
  @override
  String get rateSection => 'Paga oraria';
  @override
  String get rateLabel => 'Paga oraria';
  @override
  String get rateHelp =>
      'Il guadagno si calcola moltiplicando la paga oraria per le ore arrotondate.';
  @override
  String get rateInvalid => 'Inserisci un numero valido.';
  @override
  String get roundingHelpText => 'Si arrotonda la durata del lavoro dopo aver sottratto le pause. Inizio e fine restano invariati.';
  @override
  String get roundingSection => 'Arrotondamento';
  @override
  String get roundingIntervalTitle => 'Intervallo di arrotondamento';
  @override
  String intervalOption(int m) => '$m min';
  @override
  String get thresholdTitle => 'Soglia di arrotondamento';
  @override
  String thresholdValue(int m) => 'da $m min';
  @override
  String thresholdHelp(int interval, int threshold) =>
      'Con intervalli di $interval minuti si arrotonda per eccesso da $threshold minuti e per difetto sotto la soglia.';
  @override
  String get previewTitle => 'Anteprima del calcolo';
  @override
  String previewMinutes(int m) => '$m min lavorati';
  @override
  String get complianceSection => 'Note legali e consenso';
  @override
  String get complianceIntro =>
      'Il consenso è salvato sul dispositivo. Puoi verificarlo in qualsiasi momento.';
  @override
  String consentAcceptedOn(String date) => 'Accettato il $date';
  @override
  String get consentAgbItem => 'Condizioni accettate';
  @override
  String get consentPrivacyItem =>
      'Informativa sulla privacy presa in visione';
  @override
  String get consentPermissionsItem => 'Informazioni sui permessi lette';
  @override
  String get microphoneToggle => 'Consenti il microfono per i comandi vocali';
  @override
  String get microphoneToggleHelp => 'Facoltativo. L’inserimento manuale resta sempre disponibile.';
  @override
  String get viewLegal => 'Leggi condizioni, privacy e avvisi degli store';
  @override
  String get revokeConsent => 'Revoca consenso';
  @override
  String get revokeTitle => 'Revocare il consenso?';
  @override
  String get revokeBody =>
      'Per usare di nuovo l’app dovrai accettare le condizioni. I turni salvati rimarranno disponibili.';
  @override
  String get helpSection => 'Aiuto';
  @override
  String get replayTour => 'Ripeti la guida';
  @override
  String get replayTourHelp => 'Scopri passo dopo passo le funzioni principali.';
  @override
  String get aboutSection => 'Informazioni su StempelTakt';
  @override
  String get versionLabel => 'Versione';

  // Consent
  @override
  String get consentTitle => 'Benvenuto in StempelTakt';
  @override
  String get consentIntro =>
      'Leggi gli avvisi seguenti. La registrazione degli orari funziona offline. I servizi vocali facoltativi e le destinazioni di esportazione che scegli possono trasferire dati.';
  @override
  String get consentAgbCheck =>
      'Accetto le condizioni d’uso e mi assumo la responsabilità di controllare gli orari e i calcoli.';
  @override
  String get consentPrivacyCheck =>
      'Ho preso visione dell’informativa sulla privacy.';
  @override
  String get consentPermissionsCheck =>
      'Ho letto gli avvisi sui permessi e sugli store. I permessi del dispositivo si concedono separatamente.';
  @override
  String get consentRead => 'Leggi';
  @override
  String get consentContinue => 'Continua';
  @override
  String get consentMissingHint => 'Seleziona tutte e tre le caselle per continuare.';

  // Legal
  @override
  String get legalTitle => 'Note legali';
  @override
  String get legalTabPrivacy => 'Privacy';
  @override
  String get legalTabAgb => 'Condizioni';
  @override
  String get legalTabStore => 'Avvisi store';
  @override
  String get privacyHeading => 'Informativa sulla privacy';
  @override
  List<String> get privacyParagraphs => const [
        'Fornitore e contatto per la privacy\n'
        '$legalContact\n\n'
        'Francesco Sallia è il titolare del trattamento delle richieste che invii al fornitore. L’app non gli trasmette i dati sulle ore lavorate. Non può accedere al database locale, modificarlo o cancellarlo a distanza.',
        'Dati conservati sul dispositivo\n'
        'StempelTakt registra i tempi di lavoro, calcola le ore e i compensi stimati e genera rapporti. Un database SQLite locale conserva nomi, datori di lavoro, tipi di turno, orari di inizio e fine, pause, straordinari, note, tariffe, valute e regole di arrotondamento. Salva anche i timer attivi, la lingua, le impostazioni e il momento della conferma degli avvisi.\n\n'
        'Per il team si possono aggiungere matricola, ruolo, data di assunzione, colore, storico delle tariffe e versioni precedenti dei turni corretti. Il cambio di modalità conserva entrambi gli archivi e i timer attivi. L’app non prende decisioni automatizzate sul rapporto di lavoro o sulla retribuzione.',
        'Responsabilità in azienda\n'
        'L’impresa che decide finalità e modalità del trattamento dei dati dei dipendenti ne è titolare. Per accesso, rettifica e altri diritti, i dipendenti si rivolgono all’impresa. L’impresa deve comunicare separatamente i propri recapiti, le finalità, le basi giuridiche, le fonti dei dati, i destinatari, i tempi di conservazione e i diritti. La conferma nell’app non sostituisce tale informativa né l’eventuale consenso dei dipendenti.\n\n'
        'A seconda della finalità, il trattamento può essere necessario per eseguire il contratto di lavoro o adempiere un obbligo di legge ai sensi dell’art. 6, par. 1, lett. b o c del RGPD. In Germania va valutato anche il § 26 BDSG. Registra solo i dati necessari. Evita diagnosi e altri dati sensibili nei campi di testo libero.',
        'Sicurezza del dispositivo e schermata di blocco\n'
        'L’app non usa account, servizi cloud propri, sincronizzazione tra dispositivi, pubblicità, strumenti di analisi o tracciamento. Il database locale non ha una password separata dell’app. Proteggi il dispositivo e limita l’accesso. Il blocco facoltativo del team usa l’autenticazione di sistema. L’app riceve l’esito, senza impronte o immagini del volto.\n\n'
        'Nella modalità privata altre persone possono vedere sulla schermata di blocco il tipo di turno, anche personalizzato, l’inizio e la durata. In modalità impresa compaiono i conteggi delle persone al lavoro e in pausa e il tempo dal primo turno ancora attivo. Puoi limitare la visibilità nelle impostazioni di sistema.',
        'Comandi vocali e servizi esterni\n'
        'Quando avvii la dettatura, il servizio vocale del dispositivo elabora l’audio del microfono. In base al sistema, al fornitore e alle impostazioni, audio e testo possono essere elaborati su server esterni. StempelTakt non salva file audio. Verifica il testo prima di salvare. Puoi scrivere a mano e revocare l’accesso al microfono nelle impostazioni di sistema in qualsiasi momento.\n\n'
        'I PDF sono creati in locale e possono contenere nomi, orari, compensi e note. Anche i rapporti con soli orari possono includere note. L’esportazione può creare copie temporanee. Scegli tu la destinazione e i destinatari. L’app o il servizio scelto può salvare i file online. Consulta le rispettive informative per il trattamento, gli eventuali trasferimenti fuori dal SEE e i tempi di conservazione.',
        'Conservazione, backup e cancellazione\n'
        'I dati restano sul dispositivo fino alla cancellazione, senza scadenza automatica. I dipendenti archiviati restano nei rapporti. Eliminando un turno del team si eliminano pause e versioni precedenti. Eliminando un profilo archiviato si eliminano anche turni e storico delle tariffe. Le imprese devono verificare gli obblighi di conservazione ed eliminare i dati non più necessari.\n\n'
        'Nelle impostazioni puoi eliminare i dati del team in modalità impresa e tutti i dati dell’app in modalità privata. Se esiste un’impresa puoi eliminare anche solo i dati privati. La revoca della conferma in modalità privata conserva i turni. Elimina separatamente PDF esportati, backup cifrati del team e copie condivise. Il ripristino può reintrodurre dati precedenti.',
        'Contatti e diritti\n'
        'Se contatti il fornitore, usa i tuoi recapiti e il messaggio per rispondere. Per richieste contrattuali o precontrattuali si applica l’art. 6, par. 1, lett. b del RGPD. Per le altre vale il legittimo interesse a rispondere ai sensi della lett. f. Senza recapito potrebbe essere impossibile rispondere. Se usi la posta elettronica, i servizi di posta coinvolti trattano gli indirizzi e il messaggio per la consegna. Non inviare dati reali dei dipendenti. Le richieste vengono cancellate dopo la gestione salvo obblighi di conservazione o necessità di difesa legale.\n\n'
        'Alle condizioni previste puoi chiedere al titolare competente accesso, rettifica, cancellazione, limitazione e portabilità. Puoi opporti al trattamento basato sul legittimo interesse per motivi legati alla tua situazione particolare. Puoi revocare il consenso per il futuro. Puoi presentare reclamo a un’autorità di controllo, in particolare dove vivi o lavori.',
      ];
  @override
  String get agbHeading => 'Condizioni d’uso';
  @override
  List<String> get agbParagraphs => const [
        'Fornitore e ambito di applicazione\n'
        '$legalContact\n\n'
        'Le condizioni si applicano all’uso privato e aziendale di StempelTakt. Chi configura l’app per un’impresa deve essere autorizzato. Per ottenere l’app tramite Apple o Google si applicano anche le rispettive condizioni dello store e della licenza. Restano salvi i diritti inderogabili previsti dalla legge.',
        'Uso e funzionalità\n'
        'Puoi usare l’app secondo la licenza applicabile per registrare i tempi di lavoro personali e aziendali. I diritti sul software restano ai rispettivi titolari. Ai componenti di terzi si applicano le loro licenze. Puoi salvare e condividere i rapporti nei limiti delle tue autorizzazioni.\n\n'
        'StempelTakt funziona localmente su un dispositivo. In modalità impresa le persone autorizzate gestiscono il team in modo centralizzato. Non sono previsti account dei dipendenti, accesso remoto o sincronizzazione automatica. I turni attivi continuano al cambio di modalità. Inizio e fine dipendono dall’orologio del dispositivo. Verifica gli orari dopo cambi d’ora e viaggi.',
        'Registrazioni e calcoli\n'
        'Verifica orari inseriti e dettati, pause, assegnazioni, arrotondamenti ed esportazioni prima dell’uso. I turni notturni sono attribuiti alla data di inizio. Gli straordinari fanno parte delle ore lavorate. L’app non aggiunge automaticamente maggiorazioni, non converte valute e non calcola imposte o contributi.\n\n'
        'I compensi sono stime. Gli importi dovuti dipendono da leggi, contratti collettivi e accordi applicabili. L’app non sostituisce le buste paga o la consulenza legale o fiscale individuale. Verifica se l’impresa necessita di documenti aggiuntivi, approvazioni o registrazioni non modificabili.',
        'Responsabilità per i dati del team\n'
        'Tratta i dati altrui solo con la necessaria autorizzazione e una base giuridica valida. Informa i dipendenti, proteggi l’accesso al dispositivo e condividi i rapporti solo con destinatari autorizzati. Verifica gli obblighi di conservazione prima della cancellazione. Eliminando un turno del team si eliminano anche pause e cronologia delle modifiche.',
        'Backup e ripristino\n'
        'Salva regolarmente i dati necessari e prima di cambiare dispositivo o disinstallare l’app. Guasti, smarrimento o cancellazione possono causare la perdita dei dati. Il backup cifrato include impostazioni aziendali, profili, tariffe storiche, turni, pause e correzioni. Sono esclusi i turni privati e i PDF esterni. I PDF sono documenti e non possono essere importati come backup.\n\n'
        'Usa una password lunga e unica e custodiscila separatamente dal file. Il fornitore non può reimpostarla. Il ripristino è possibile solo in un’impresa senza dipendenti. Importa la configurazione salvata e mantiene l’impostazione di blocco locale. Controlla anche i timer attivi ripristinati.',
        'Difetti, responsabilità e fine dell’utilizzo\n'
        'Per i difetti e la responsabilità per danni si applicano le disposizioni di legge. Le indicazioni sulla verifica e sul backup dei dati non limitano i diritti previsti dalla legge. Puoi interrompere l’uso in qualsiasi momento. Conserva prima i documenti necessari ed elimina separatamente i dati superflui e le copie esterne.',
      ];
  @override
  String get storeHeading => 'Informazioni su App Store e Google Play';
  @override
  List<String> get storeParagraphs => const [
        'StempelTakt per Android e iOS\n'
        'Per registrare manualmente gli orari non occorrono un account StempelTakt o una connessione internet. Apple e Google gestiscono download e aggiornamenti tramite gli store secondo le rispettive condizioni. La conferma di questi avvisi non concede permessi sul dispositivo.',
        'Microfono e riconoscimento vocale\n'
        'La dettatura facoltativa in modalità privata richiede il microfono e, su iOS, il permesso per il riconoscimento vocale. Il servizio di sistema può usare internet e inviare la voce al fornitore. Evita informazioni riservate. Se rifiuti puoi comunque timbrare e inserire gli orari manualmente.',
        'Notifiche e attività in tempo reale\n'
        'Android può chiedere il permesso per le notifiche dei turni attivi. Sugli iPhone compatibili l’app usa le attività in tempo reale. Le informazioni possono essere visibili a dispositivo bloccato o rimosse dal sistema. Se la visualizzazione scompare il turno resta attivo. Apri l’app per controllarlo o terminarlo.',
        'Blocco del dispositivo e permessi\n'
        'Se attivi il blocco del team, conferma l’accesso con un metodo supportato, come codice del dispositivo, impronta digitale o Face ID. Senza verifica i dati protetti restano bloccati. Puoi controllare e modificare i permessi nelle impostazioni di sistema.',
        'PDF e file di backup\n'
        'Scegli la destinazione dei rapporti nel menu di condivisione e la posizione dei backup nel selettore dei file. Per conservarli in locale scegli una cartella del dispositivo senza sincronizzazione cloud. Controlla nomi, note e compensi prima della condivisione. La protezione con password del backup non si applica ai PDF.',
        'Contatta StempelTakt\n'
        '$legalContact',
      ];

  // Tour
  @override
  String tourTitle(TourStep step) => switch (step) {
        TourStep.punch => 'Il timbro',
        TourStep.shifts => 'Tipi di turno e turni',
        TourStep.voice => 'Comandi vocali',
        TourStep.calendar => 'Calendario',
        TourStep.analytics => 'Resoconti per periodo',
        TourStep.export => 'Esportazione PDF',
        TourStep.rounding => 'Paga e arrotondamento',
        TourStep.legalHelp => 'Lingua, note legali e aiuto',
      };
  @override
  String tourBody(TourStep step) => switch (step) {
        TourStep.punch =>
          'Tocca Pausa per sospendere il conteggio e Riprendi per continuare. La timbratura di uscita termina anche la pausa. Inizio e pause restano salvati alla chiusura.',
        TourStep.shifts =>
          'Scegli il tipo di turno e, se vuoi, l’azienda prima di timbrare. Puoi modificarli in seguito.',
        TourStep.voice =>
          'Prova a dire «Oggi dalle 9 alle 17, di cui due ore di straordinario». Conferma il turno prima di salvarlo.',
        TourStep.calendar =>
          'Tocca il mese per scorrere mesi e anni. Oggi ti riporta alla data attuale. L’azzurro indica oggi, il blu un giorno lavorato. Oggi può avere entrambi i colori.',
        TourStep.analytics =>
          'Seleziona giorno, settimana, mese, anno o periodo. Filtra per azienda per vedere ore e guadagni.',
        TourStep.export =>
          'Per PDF separati seleziona un’azienda alla volta. Verifica il periodo e conferma la condivisione.',
        TourStep.rounding =>
          'Imposta la paga oraria e l’arrotondamento. L’anteprima mostra subito il risultato.',
        TourStep.legalHelp =>
          'In alto puoi passare alla modalità impresa per gestire dipendenti, orari e rapporti. Qui puoi cambiare lingua, leggere le condizioni, ripetere la guida o cancellare i dati digitando ELIMINA.',
      };
  @override
  String get tourNext => 'Avanti';
  @override
  String get tourBack => 'Indietro';
  @override
  String get tourSkip => 'Salta';
  @override
  String get tourFinish => 'Inizia';
  @override
  String tourProgress(int i, int n) => 'Passaggio $i di $n';
}
