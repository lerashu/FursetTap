import SwiftUI
import MapKit
import CoreLocation
import UserNotifications
import StoreKit
import UIKit

private struct Deal: Identifiable {
    let id: String
    let name: String
    let category: String
    let district: String
    let address: String
    let offer: String
    let terms: String
    let phone: String
    let sourceName: String
    let sourceURL: String
    let symbol: String
    let colors: [Color]

    var percent: Int {
        let digits = offer.prefix { $0.isNumber }
        return Int(digits) ?? 0
    }
}

private struct VenueReview: Identifiable, Codable {
    let id: UUID
    let reviewerID: String
    let author: String
    let rating: Int
    let text: String
    let createdAt: Date
}

private let sourceURL = "https://telebesen.com/endirimler/"
private let deals: [Deal] = [
    Deal(id: "mokcup", name: "MokCup Coffee", category: "Kafe", district: "Xətai", address: "Sergey Senyuşkin küçəsi 45A, Xətai, Bakı", offer: "50% endirim", terms: "TələbəSən-in endirim siyahısında 50% endirim kimi göstərilib. Endirimin tətbiq şərtini və uyğun məhsulları məkana getməzdən əvvəl təsdiqləyin.", phone: "+994505009964", sourceName: "TələbəSən", sourceURL: sourceURL, symbol: "cup.and.saucer.fill", colors: [Color(red: 0.42, green: 0.28, blue: 0.22), Color(red: 0.72, green: 0.48, blue: 0.31)]),
    Deal(id: "sera", name: "Sera Coffee", category: "Kafe", district: "Yasamal", address: "Azərbaycan prospekti 91B, Yasamal, Bakı", offer: "20% endirim", terms: "TələbəSən-in endirim siyahısında 20% endirim kimi göstərilib. Endirimin tətbiq şərtini və uyğun məhsulları məkana getməzdən əvvəl təsdiqləyin.", phone: "+994509770107", sourceName: "TələbəSən", sourceURL: sourceURL, symbol: "cup.and.saucer.fill", colors: [Color(red: 0.30, green: 0.25, blue: 0.40), Color(red: 0.58, green: 0.43, blue: 0.67)]),
    Deal(id: "snacky", name: "Snacky Baku", category: "Yemək", district: "28 May", address: "Dilarə Əliyeva küçəsi 225, Bakı", offer: "15% endirim", terms: "TələbəSən-in endirim siyahısında 15% endirim kimi göstərilib. Endirimin tətbiq şərtini və uyğun məhsulları məkana getməzdən əvvəl təsdiqləyin.", phone: "+994558200210", sourceName: "TələbəSən", sourceURL: sourceURL, symbol: "takeoutbag.and.cup.and.straw.fill", colors: [Color(red: 0.65, green: 0.28, blue: 0.19), Color(red: 0.90, green: 0.51, blue: 0.27)]),
    Deal(id: "sensum", name: "Sensum Coffee & Bakery", category: "Kafe", district: "Yasamal", address: "Mərkəzi Park, Yasamal, Bakı", offer: "10% endirim", terms: "TələbəSən-in endirim siyahısında Mərkəzi Park filialı üçün 10% endirim göstərilib. Endirimin tətbiq şərtini və uyğun məhsulları məkana getməzdən əvvəl təsdiqləyin.", phone: "+994552084825", sourceName: "TələbəSən", sourceURL: sourceURL, symbol: "birthday.cake.fill", colors: [Color(red: 0.58, green: 0.34, blue: 0.29), Color(red: 0.84, green: 0.57, blue: 0.42)]),
    Deal(id: "stopcafe", name: "Stop Cafe", category: "Kafe", district: "Xətai", address: "M. Mehdizadə küçəsi, Capital Plaza, Bakı", offer: "15% endirim", terms: "TələbəSən-in endirim siyahısında 15% endirim kimi göstərilib. Endirimin tətbiq şərtini və uyğun məhsulları məkana getməzdən əvvəl təsdiqləyin.", phone: "+994556840333", sourceName: "TələbəSən", sourceURL: sourceURL, symbol: "cup.and.saucer.fill", colors: [Color(red: 0.19, green: 0.39, blue: 0.36), Color(red: 0.34, green: 0.63, blue: 0.53)]),
    Deal(id: "sultan", name: "Sultan Concept Store", category: "Alış-veriş", district: "İçərişəhər", address: "Böyük Qala küçəsi 16, İçərişəhər, Bakı", offer: "5–15% endirim", terms: "Endirim modelə görə 5–15% aralığında dəyişir. Siyahıda bütün modellər qeyd olunub; uyğun modelin qiymətini mağazada dəqiqləşdirin.", phone: "+994777341818", sourceName: "TələbəSən", sourceURL: sourceURL, symbol: "bag.fill", colors: [Color(red: 0.15, green: 0.31, blue: 0.43), Color(red: 0.27, green: 0.58, blue: 0.67)]),
    Deal(id: "yogavidya", name: "Yoga Vidya", category: "Xidmət", district: "Nəsimi", address: "Nizami küçəsi 207, Nəsimi, Bakı", offer: "25% endirim", terms: "TələbəSən-in endirim siyahısında 25% endirim göstərilib. Abunəlik və dərs şərtlərini əvvəlcədən məkanla dəqiqləşdirin.", phone: "+994505212630", sourceName: "TələbəSən", sourceURL: sourceURL, symbol: "figure.yoga", colors: [Color(red: 0.20, green: 0.36, blue: 0.32), Color(red: 0.43, green: 0.61, blue: 0.44)]),
    Deal(id: "dirdir", name: "DırDır Anticafe", category: "Əyləncə", district: "Sahil", address: "Zərifə Əliyeva prospekti 21/9, Sahil metrosu, Bakı", offer: "İlk saat ₼4", terms: "İlk saat ₼4, növbəti hər saat ₼3. Çay, qəhvə, şirniyyat və sərin içkilər qiymətə daxildir. Hər gün 11:00–23:00.", phone: "+994775530305", sourceName: "DırDır Anticafe", sourceURL: "https://www.dirdir.az/", symbol: "gamecontroller.fill", colors: [Color(red: 0.20, green: 0.35, blue: 0.37), Color(red: 0.31, green: 0.59, blue: 0.60)])
]

private let areas = ["Bütün Bakı", "28 May", "İçərişəhər", "Nəsimi", "Sahil", "Xətai", "Yasamal"]

private struct CategoryStyle {
    let symbol: String
    let colors: [Color]
}

struct ContentView: View {
    @AppStorage("fursettap.language") private var languageCode = "system"
    @AppStorage("fursettap.theme") private var theme = "system"
    @AppStorage("fursettap.newOfferAlerts") private var newOfferAlerts = false
    @AppStorage("fursettap.savedDeals") private var savedIDsJSON = "[]"
    @AppStorage("fursettap.area") private var selectedArea = "Bütün Bakı"
    @AppStorage("fursettap.profileName") private var profileName = ""
    @AppStorage("fursettap.venueReviews") private var venueReviewsJSON = "{}"
    @AppStorage("fursettap.reviewerID") private var reviewerID = ""
    @AppStorage("fursettap.staleReports") private var staleReportsJSON = "[]"
    @AppStorage("fursettap.lastSourceCheck") private var lastSourceCheck = ""
    @State private var reviewDraft = ""
    @State private var reviewRating = 5
    @State private var reviewStatus = ""
    @State private var query = ""
    @State private var selectedCategory = "Hamısı"
    @State private var selectedTab = "Kəşf et"
    @State private var selectedDeal: Deal?
    @State private var showLocationPicker = false
    @State private var showNotifications = false
    @State private var showSettings = false
    @State private var showOfferSuggestion = false
    @State private var showSponsorApplication = false
    @State private var sortByDiscount = false
    @State private var onlyOpenNow = false
    @State private var onlyStudentDeals = false
    @State private var isRefreshing = false
    @State private var refreshStatus = ""
    @State private var currentDeals: [Deal] = deals
    @State private var mapCoordinates: [String: CLLocationCoordinate2D] = [:]
    @State private var mapIsLoading = false
    @State private var mapPosition = MapCameraPosition.region(MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 40.374, longitude: 49.843), span: MKCoordinateSpan(latitudeDelta: 0.085, longitudeDelta: 0.105)))

    private let categories = ["Hamısı", "Yemək", "Kafe", "Alış-veriş", "Xidmət", "Əyləncə"]
    @Environment(\.colorScheme) private var colorScheme
    private var ink: Color { .primary }
    private var muted: Color { .secondary }
    private var paper: Color { colorScheme == .dark ? Color(uiColor: .systemBackground) : Color(red: 0.97, green: 0.97, blue: 0.94) }
    private var card: Color { colorScheme == .dark ? Color(uiColor: .secondarySystemBackground) : .white }
    private let green = Color(red: 0.15, green: 0.39, blue: 0.30)
    private var appLocale: Locale { languageCode == "system" ? .autoupdatingCurrent : Locale(identifier: languageCode) }
    @Environment(\.scenePhase) private var scenePhase

    private var savedIDs: Set<String> {
        Set((try? JSONDecoder().decode([String].self, from: Data(savedIDsJSON.utf8))) ?? [])
    }

    private var visibleDeals: [Deal] {
        let matches = currentDeals.filter { deal in
            let categoryMatches = selectedCategory == "Hamısı" || deal.category == selectedCategory
            let areaMatches = selectedArea == "Bütün Bakı" || deal.district.localizedCaseInsensitiveContains(selectedArea) || deal.address.localizedCaseInsensitiveContains(selectedArea)
            let searchMatches = query.isEmpty || "\(deal.name) \(deal.category) \(deal.district) \(deal.address)".localizedCaseInsensitiveContains(query)
            let savedMatches = selectedTab != "Seçilmişlər" || savedIDs.contains(deal.id)
            let studentMatches = !onlyStudentDeals || deal.sourceName == "TələbəSən"
            let openMatches = !onlyOpenNow || isOpenNow(deal)
            return categoryMatches && areaMatches && searchMatches && savedMatches && studentMatches && openMatches
        }
        return sortByDiscount ? matches.sorted { $0.percent > $1.percent } : matches
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            paper.ignoresSafeArea()
            content
            tabBar
        }
        .environment(\.locale, appLocale)
        .preferredColorScheme(theme == "system" ? nil : (theme == "dark" ? .dark : .light))
        .sheet(item: $selectedDeal) { deal in detailSheet(deal) }
        .sheet(isPresented: $showLocationPicker) { locationPicker }
        .sheet(isPresented: $showNotifications) { NotificationSettingsView() }
        .sheet(isPresented: $showSettings) {
            AppSettingsView(languageCode: $languageCode, theme: $theme)
                .environment(\.locale, appLocale)
                .preferredColorScheme(theme == "system" ? nil : (theme == "dark" ? .dark : .light))
        }
        .sheet(isPresented: $showOfferSuggestion) { OfferSuggestionView() }
        .sheet(isPresented: $showSponsorApplication) { SponsorApplicationView() }
        .task {
            await refreshDeals()
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            guard newPhase == .active, oldPhase != .active else { return }
            Task { await refreshDeals() }
        }
        .task(id: selectedTab) {
            if selectedTab == "Xəritə" { await geocodeVisibleDeals() }
        }
    }

    @ViewBuilder private var content: some View {
        switch selectedTab {
        case "Xəritə": mapScreen
        case "Profil": profileScreen
        default: exploreScreen
        }
    }

    private var exploreScreen: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                header
                if !refreshStatus.isEmpty {
                    Text(refreshStatus).font(.system(size: 11, weight: .medium)).foregroundStyle(muted)
                }
                searchBox
                categoryPicker
                if selectedTab == "Kəşf et" { sponsoredSection }
                if selectedTab == "Kəşf et", let featured = visibleDeals.first {
                    featuredCard(featured)
                }
                sectionHeader
                if visibleDeals.isEmpty {
                    ContentUnavailableView(selectedTab == "Seçilmişlər" ? "Hələ seçilmiş yoxdur" : "Fürsət tapılmadı", systemImage: selectedTab == "Seçilmişlər" ? "heart" : "magnifyingglass", description: Text(selectedTab == "Seçilmişlər" ? "Bəyəndiyiniz fürsətlərin yanındakı ürəyə toxunun." : "Axtarışı, ərazini və ya kateqoriyanı dəyişin."))
                        .frame(maxWidth: .infinity).padding(.top, 22)
                } else {
                    VStack(spacing: 12) {
                        ForEach(visibleDeals) { deal in dealCard(deal) }
                    }
                }
                if selectedTab == "Kəşf et" { comingSoonSection }
                sourceNote
            }
            .padding(.horizontal, 20).padding(.top, 12).padding(.bottom, 105)
        }
        .refreshable { await refreshDeals() }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text("FürsətTap").font(.system(size: 19, weight: .bold, design: .rounded)).foregroundStyle(ink)
                Button { showLocationPicker = true } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "location.fill").font(.system(size: 12, weight: .semibold)).foregroundStyle(green)
                        Text(selectedArea == "Bütün Bakı" ? localize("Bakı, Azərbaycan") : String(format: localize("Bakı · %@"), selectedArea)).font(.system(size: 14, weight: .semibold)).foregroundStyle(ink)
                        Image(systemName: "chevron.down").font(.system(size: 10, weight: .bold)).foregroundStyle(muted)
                    }
                }.buttonStyle(.plain)
            }
            Spacer()
            Button {
                Task { await refreshDeals() }
            } label: {
                Image(systemName: isRefreshing ? "arrow.triangle.2.circlepath" : "arrow.clockwise")
                    .font(.system(size: 16, weight: .semibold)).foregroundStyle(green)
                    .frame(width: 42, height: 42).background(card, in: Circle())
            }.buttonStyle(.plain).disabled(isRefreshing).accessibilityLabel("Fürsətləri yenilə")
            Button { showNotifications = true } label: {
                Image(systemName: "bell.badge").font(.system(size: 17, weight: .medium)).foregroundStyle(ink)
                    .frame(width: 42, height: 42).background(card, in: Circle())
            }.buttonStyle(.plain).accessibilityLabel("Bildiriş ayarları")
        }
    }

    private var sponsoredSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("Sponsorlu yerlər").font(.system(size: 16, weight: .bold, design: .rounded)).foregroundStyle(ink)
                Spacer()
                Text("REKLAM").font(.system(size: 9, weight: .heavy)).tracking(0.8).foregroundStyle(muted)
            }
            HStack(spacing: 12) {
                Image(systemName: "megaphone.fill").font(.system(size: 23)).foregroundStyle(.white)
                    .frame(width: 48, height: 48).background(green, in: RoundedRectangle(cornerRadius: 14))
                VStack(alignment: .leading, spacing: 4) {
                    Text("Biznesinizi Bakı ilə tanıdın").font(.system(size: 13, weight: .bold)).foregroundStyle(ink)
                    Text("Ödənişli reklam üçün yer sifariş edin").font(.system(size: 11)).foregroundStyle(muted)
                }
                Spacer(minLength: 2)
                Button { showSponsorApplication = true } label: {
                    Image(systemName: "arrow.right").font(.system(size: 13, weight: .bold)).foregroundStyle(green)
                        .frame(width: 34, height: 34).background(green.opacity(0.09), in: Circle())
                }.buttonStyle(.plain).accessibilityLabel("Reklam sifariş et")
            }
            .padding(13).background(card, in: RoundedRectangle(cornerRadius: 18))
        }
    }

    private var searchBox: some View {
        HStack(spacing: 11) {
            Image(systemName: "magnifyingglass").foregroundStyle(muted)
            TextField("Fürsət, məkan və ya ərazi axtar", text: $query).font(.system(size: 14)).tint(green)
                .autocorrectionDisabled()
            if !query.isEmpty {
                Button { query = "" } label: { Image(systemName: "xmark.circle.fill").foregroundStyle(muted) }.buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 15).frame(height: 50).background(card, in: RoundedRectangle(cornerRadius: 15))
    }

    private var categoryPicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(categories, id: \.self) { category in
                    let active = selectedCategory == category
                    Button { selectedCategory = category } label: {
                        Text(LocalizedStringKey(category)).font(.system(size: 13, weight: .semibold)).foregroundStyle(active ? .white : ink)
                            .padding(.horizontal, 15).frame(height: 37).background(active ? green : card, in: Capsule())
                    }.buttonStyle(.plain)
                }
            }
        }
    }

    private func featuredCard(_ deal: Deal) -> some View {
        Button { selectedDeal = deal } label: {
            ZStack(alignment: .leading) {
                LinearGradient(colors: categoryStyle(for: deal).colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                Circle().fill(.white.opacity(0.08)).frame(width: 180, height: 180).offset(x: 245, y: -45)
                VStack(alignment: .leading, spacing: 11) {
                    Label("MƏNBƏDƏ GÖSTƏRİLƏN FÜRSƏT", systemImage: "sparkles").font(.system(size: 9, weight: .heavy)).tracking(0.8).foregroundStyle(.white.opacity(0.82))
                    Text(deal.name).font(.system(size: 23, weight: .bold, design: .rounded)).foregroundStyle(.white)
                    HStack(spacing: 8) {
                        Text(displayOffer(deal)).font(.system(size: 12, weight: .bold)).foregroundStyle(ink).padding(.horizontal, 11).padding(.vertical, 8).background(Color(red: 0.96, green: 0.78, blue: 0.44), in: Capsule())
                        Text(String(format: localize("%@ · Mənbəyə bax"), deal.district)).font(.system(size: 12, weight: .medium)).foregroundStyle(.white.opacity(0.88))
                    }
                }.padding(20)
            }.frame(height: 160).clipShape(RoundedRectangle(cornerRadius: 22))
        }.buttonStyle(.plain)
    }

    private var sectionHeader: some View {
        HStack(alignment: .firstTextBaseline) {
            Text(selectedTab == "Seçilmişlər" ? "Seçilmiş fürsətlər" : "Bakıda aktiv endirimlər")
                .font(.system(size: 19, weight: .bold, design: .rounded)).foregroundStyle(ink)
            Spacer()
            Menu {
                Button { sortByDiscount.toggle() } label: {
                    Label(sortByDiscount ? "Sıralamanı sıfırla" : "Endirim faizi", systemImage: "percent")
                }
                Button { onlyOpenNow.toggle() } label: {
                    Label(onlyOpenNow ? "Açıq indi: aktiv" : "Yalnız indi açıq", systemImage: "clock")
                }
                Button { onlyStudentDeals.toggle() } label: {
                    Label(onlyStudentDeals ? "Tələbə endirimi: aktiv" : "Tələbə endirimləri", systemImage: "graduationcap")
                }
            } label: {
                Label("Filtr", systemImage: "slider.horizontal.3").font(.system(size: 11, weight: .semibold)).foregroundStyle(green)
            }
        }
    }

    private func dealCard(_ deal: Deal) -> some View {
        HStack(spacing: 12) {
            Button { selectedDeal = deal } label: {
                HStack(spacing: 12) {
                    ZStack {
                        LinearGradient(colors: categoryStyle(for: deal).colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                        Image(systemName: deal.symbol.isEmpty ? categoryStyle(for: deal).symbol : deal.symbol)
                            .font(.system(size: 25, weight: .semibold)).foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.16), radius: 3, y: 2)
                    }.frame(width: 70, height: 76).clipShape(RoundedRectangle(cornerRadius: 14))
                    VStack(alignment: .leading, spacing: 6) {
                        Text(displayOffer(deal).uppercased(with: appLocale)).font(.system(size: 9, weight: .heavy)).tracking(0.4).foregroundStyle(categoryStyle(for: deal).colors[0])
                            .padding(.horizontal, 7).padding(.vertical, 4).background(categoryStyle(for: deal).colors[0].opacity(0.10), in: Capsule())
                        Text(deal.name).font(.system(size: 14, weight: .bold)).foregroundStyle(ink).lineLimit(1)
                        HStack(spacing: 4) { Text(localize(deal.category)); Text("·"); Text(deal.district) }.font(.system(size: 11, weight: .medium)).foregroundStyle(muted).lineLimit(1)
                    }
                    Spacer(minLength: 0)
                }
                .contentShape(Rectangle())
            }.buttonStyle(.plain)
            Button { toggleSaved(deal) } label: {
                Image(systemName: savedIDs.contains(deal.id) ? "heart.fill" : "heart")
                    .font(.system(size: 18, weight: .medium)).foregroundStyle(savedIDs.contains(deal.id) ? .pink : muted)
                    .frame(width: 36, height: 48).contentShape(Rectangle())
            }.buttonStyle(.plain).accessibilityLabel(savedIDs.contains(deal.id) ? "Seçilmişlərdən çıxar" : "Seçilmişlərə əlavə et")
        }
        .padding(10).background(card, in: RoundedRectangle(cornerRadius: 17))
    }

    private var sourceNote: some View {
        Text("Endirimlər TələbəSən-in açıq siyahısından götürülüb. Şərtlər dəyişə bilər; istifadə etməzdən əvvəl mənbəni və məkanı yoxlayın.")
            .font(.system(size: 11)).foregroundStyle(muted).fixedSize(horizontal: false, vertical: true).padding(.top, 3)
    }

    private var comingSoonSection: some View {
        VStack(alignment: .leading, spacing: 11) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Yaxında FürsətTap-da")
                    .font(.system(size: 18, weight: .bold, design: .rounded)).foregroundStyle(ink)
                Text("Yeni tərəfdaşlar qoşulduqca bu bölmələr açılacaq")
                    .font(.system(size: 11, weight: .medium)).foregroundStyle(muted)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    comingSoonCard(title: "Marketlər", subtitle: "Gündəlik alış-veriş", symbol: "basket.fill", colors: [Color(red: 0.16, green: 0.48, blue: 0.36), Color(red: 0.35, green: 0.68, blue: 0.43)])
                    comingSoonCard(title: "Nəqliyyat", subtitle: "Gediş və səyahət", symbol: "tram.fill", colors: [Color(red: 0.16, green: 0.37, blue: 0.64), Color(red: 0.30, green: 0.57, blue: 0.81)])
                    comingSoonCard(title: "Kino və tədbirlər", subtitle: "Şəhərdə planlar", symbol: "ticket.fill", colors: [Color(red: 0.48, green: 0.27, blue: 0.61), Color(red: 0.68, green: 0.38, blue: 0.66)])
                    comingSoonCard(title: "Gözəllik və sağlamlıq", subtitle: "Baxım və xidmətlər", symbol: "sparkles", colors: [Color(red: 0.73, green: 0.32, blue: 0.40), Color(red: 0.89, green: 0.52, blue: 0.48)])
                    comingSoonCard(title: "Elektronika", subtitle: "Texnika və aksesuarlar", symbol: "headphones", colors: [Color(red: 0.22, green: 0.35, blue: 0.48), Color(red: 0.40, green: 0.52, blue: 0.64)])
                }
            }
        }
        .padding(.top, 3)
    }

    private func comingSoonCard(title: String, subtitle: String, symbol: String, colors: [Color]) -> some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack {
                Image(systemName: symbol).font(.system(size: 17, weight: .semibold))
                    .frame(width: 34, height: 34).background(.white.opacity(0.18), in: RoundedRectangle(cornerRadius: 10))
                Spacer()
                Text("YAXINDA").font(.system(size: 8, weight: .heavy)).tracking(0.7)
                    .padding(.horizontal, 7).padding(.vertical, 5).background(.white.opacity(0.16), in: Capsule())
            }
            VStack(alignment: .leading, spacing: 3) {
                Text(LocalizedStringKey(title)).font(.system(size: 13, weight: .bold)).lineLimit(1)
                Text(LocalizedStringKey(subtitle)).font(.system(size: 10, weight: .medium)).foregroundStyle(.white.opacity(0.8)).lineLimit(1)
            }
        }
        .foregroundStyle(.white)
        .padding(12)
        .frame(width: 176, height: 104, alignment: .leading)
        .background(LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 17))
        .accessibilityElement(children: .combine)
    }

    private func categoryStyle(for deal: Deal) -> CategoryStyle {
        switch deal.category {
        case "Kafe":
            return CategoryStyle(symbol: "cup.and.saucer.fill", colors: [Color(red: 0.42, green: 0.27, blue: 0.20), Color(red: 0.73, green: 0.48, blue: 0.29)])
        case "Yemək":
            return CategoryStyle(symbol: "fork.knife", colors: [Color(red: 0.68, green: 0.25, blue: 0.16), Color(red: 0.91, green: 0.48, blue: 0.24)])
        case "Alış-veriş":
            return CategoryStyle(symbol: "bag.fill", colors: [Color(red: 0.19, green: 0.31, blue: 0.57), Color(red: 0.34, green: 0.49, blue: 0.78)])
        case "Xidmət":
            return CategoryStyle(symbol: "figure.yoga", colors: [Color(red: 0.18, green: 0.39, blue: 0.31), Color(red: 0.36, green: 0.63, blue: 0.43)])
        default:
            return CategoryStyle(symbol: "gamecontroller.fill", colors: [Color(red: 0.12, green: 0.37, blue: 0.39), Color(red: 0.27, green: 0.61, blue: 0.61)])
        }
    }

    private var mapScreen: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Xəritədə fürsətlər").font(.system(size: 20, weight: .bold, design: .rounded)).foregroundStyle(ink)
                    Text(selectedArea == "Bütün Bakı" ? localize("Bakı üzrə məkanlar") : localize(selectedArea)).font(.system(size: 12)).foregroundStyle(muted)
                }
                Spacer()
                Button { resetMap() } label: {
                    Image(systemName: "scope").font(.system(size: 16, weight: .semibold)).foregroundStyle(green).frame(width: 42, height: 42).background(card, in: Circle())
                }.buttonStyle(.plain).accessibilityLabel("Xəritəni Bakıya qaytar")
            }.padding(.horizontal, 20).padding(.top, 12)

            Map(position: $mapPosition) {
                ForEach(visibleDeals) { deal in
                    if let coordinate = mapCoordinates[deal.id] {
                        Annotation(deal.name, coordinate: coordinate, anchor: .bottom) {
                            Button { selectedDeal = deal } label: {
                                VStack(spacing: 2) {
                                    Text(displayOffer(deal)).font(.system(size: 9, weight: .heavy)).foregroundStyle(.white).padding(.horizontal, 8).padding(.vertical, 6).background(categoryStyle(for: deal).colors[0], in: Capsule())
                                    Image(systemName: "triangle.fill").font(.system(size: 8)).foregroundStyle(categoryStyle(for: deal).colors[0]).rotationEffect(.degrees(180)).offset(y: -3)
                                }
                            }.buttonStyle(.plain)
                        }
                    }
                }
            }
            .mapStyle(.standard(elevation: .realistic))
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(.horizontal, 12)
            .overlay(alignment: .center) {
                if mapIsLoading && mapCoordinates.isEmpty {
                    ProgressView("Məkanlar xəritəyə əlavə olunur…").padding(14).background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
                } else if !mapIsLoading && mapCoordinates.isEmpty {
                    Label("Ünvanları xəritədə yükləmək mümkün olmadı", systemImage: "mappin.slash")
                        .font(.system(size: 12, weight: .medium)).padding(14).background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
                }
            }

            Text("Məkanlar · toxunaraq fürsəti açın").font(.system(size: 13, weight: .semibold)).foregroundStyle(ink).padding(.horizontal, 20)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(visibleDeals) { deal in
                        Button { selectedDeal = deal; if let c = mapCoordinates[deal.id] { mapPosition = .region(MKCoordinateRegion(center: c, span: MKCoordinateSpan(latitudeDelta: 0.025, longitudeDelta: 0.03))) } } label: {
                            VStack(alignment: .leading, spacing: 6) {
                                Text(displayOffer(deal).uppercased(with: appLocale)).font(.system(size: 9, weight: .heavy)).foregroundStyle(green)
                                Text(deal.name).font(.system(size: 13, weight: .bold)).foregroundStyle(ink).lineLimit(1)
                                Text(deal.district).font(.system(size: 11)).foregroundStyle(muted)
                            }.frame(width: 155, alignment: .leading).padding(12).background(card, in: RoundedRectangle(cornerRadius: 14))
                        }.buttonStyle(.plain)
                    }
                }.padding(.horizontal, 16).padding(.bottom, 4)
            }
            .padding(.bottom, 92)
        }
    }

    private var profileScreen: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                Text("Profil").font(.system(size: 26, weight: .bold, design: .rounded)).foregroundStyle(ink)
                HStack(spacing: 14) {
                    Image(systemName: "person.crop.circle.fill").font(.system(size: 52)).foregroundStyle(green)
                    VStack(alignment: .leading, spacing: 7) {
                        TextField("Adınızı yazın", text: $profileName).font(.system(size: 16, weight: .semibold)).textFieldStyle(.roundedBorder)
                        Text("Adınız bu cihazda saxlanılır").font(.system(size: 11)).foregroundStyle(muted)
                    }
                }.padding(16).background(card, in: RoundedRectangle(cornerRadius: 18))

                HStack(spacing: 12) {
                    profileStat(value: "\(savedIDs.count)", label: "Seçilmiş", icon: "heart.fill")
                    profileStat(value: "\(currentDeals.count)", label: "Mənbəli fürsət", icon: "tag.fill")
                }

                VStack(spacing: 0) {
                    profileRow(icon: "location", title: "Seçilmiş ərazi", value: localize(selectedArea)) { showLocationPicker = true }
                    Divider().padding(.leading, 50)
                    profileRow(icon: "globe", title: "Dil və görünüş", value: localize("4 dil · Sistem / açıq / tünd")) { showSettings = true }
                    Divider().padding(.leading, 50)
                    profileRow(icon: "bell", title: "Gündəlik xatırlatma", value: "Bildiriş ayarları") { showNotifications = true }
                    Divider().padding(.leading, 50)
                    profileRow(icon: "heart", title: "Seçilmiş fürsətlər", value: String(format: localize("%@ saxlanılıb"), "\(savedIDs.count)")) { selectedTab = "Seçilmişlər" }
                    Divider().padding(.leading, 50)
                    profileRow(icon: "plus.message", title: "Fürsət təklif et", value: "Yoxlama üçün göndər") { showOfferSuggestion = true }
                    Divider().padding(.leading, 50)
                    profileRow(icon: "megaphone", title: "Sponsorlu reklam", value: "Ödənişli yer sifariş et") { showSponsorApplication = true }
                    Divider().padding(.leading, 50)
                    Link(destination: URL(string: sourceURL)!) {
                        HStack(spacing: 12) {
                            Image(systemName: "checkmark.seal").foregroundStyle(green).frame(width: 26)
                            Text("Endirim mənbəsini aç").font(.system(size: 14, weight: .semibold)).foregroundStyle(ink)
                            Spacer()
                            Image(systemName: "arrow.up.right").font(.system(size: 11, weight: .semibold)).foregroundStyle(muted)
                        }.padding(.vertical, 14).contentShape(Rectangle())
                    }
                }.padding(.horizontal, 14).background(card, in: RoundedRectangle(cornerRadius: 18))

                Text("FürsətTap endirimləri açıq mənbələrdən göstərir. Məkanlar təklif şərtlərini dəyişə bilər; istifadə etməzdən əvvəl mənbədə və məkanda yoxlayın.")
                    .font(.system(size: 12)).foregroundStyle(muted).fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 90)
            }.padding(.horizontal, 20).padding(.top, 22)
        }
    }

    private func profileStat(value: String, label: String, icon: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: icon).foregroundStyle(green)
            VStack(alignment: .leading, spacing: 2) {
                Text(value).font(.system(size: 17, weight: .bold)).foregroundStyle(ink)
                Text(localize(label)).font(.system(size: 10, weight: .medium)).foregroundStyle(muted)
            }
            Spacer(minLength: 0)
        }.padding(13).frame(maxWidth: .infinity).background(card, in: RoundedRectangle(cornerRadius: 15))
    }

    private func profileRow(icon: String, title: String, value: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon).foregroundStyle(green).frame(width: 26)
                VStack(alignment: .leading, spacing: 3) {
                    Text(localize(title)).font(.system(size: 14, weight: .semibold)).foregroundStyle(ink)
                    Text(localize(value)).font(.system(size: 11)).foregroundStyle(muted)
                }
                Spacer()
                Image(systemName: "chevron.right").font(.system(size: 10, weight: .bold)).foregroundStyle(muted)
            }.padding(.vertical, 13).contentShape(Rectangle())
        }.buttonStyle(.plain)
    }

    private var tabBar: some View {
        HStack(spacing: 0) {
            tabItem("Kəşf et", icon: "safari")
            tabItem("Seçilmişlər", icon: "heart")
            tabItem("Xəritə", icon: "map")
            tabItem("Profil", icon: "person.crop.circle")
        }
        .padding(.top, 11).padding(.bottom, 24).background(card.shadow(.drop(color: .black.opacity(0.07), radius: 14, y: -4)))
    }

    private func tabItem(_ title: String, icon: String) -> some View {
        Button { selectedTab = title } label: {
            VStack(spacing: 5) {
                Image(systemName: icon).font(.system(size: 18, weight: selectedTab == title ? .semibold : .regular))
                Text(localize(title)).font(.system(size: 9, weight: selectedTab == title ? .bold : .medium))
            }.foregroundStyle(selectedTab == title ? green : muted).frame(maxWidth: .infinity).contentShape(Rectangle())
        }.buttonStyle(.plain)
    }

    private var locationPicker: some View {
        NavigationStack {
            List(areas, id: \.self) { area in
                Button {
                    selectedArea = area
                    showLocationPicker = false
                    if selectedTab == "Xəritə" { Task { await geocodeVisibleDeals() } }
                } label: {
                    HStack {
                        Text(area).foregroundStyle(ink)
                        Spacer()
                        if area == selectedArea { Image(systemName: "checkmark").foregroundStyle(green) }
                    }
                }
            }
            .navigationTitle("Ərazi seç")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Bağla") { showLocationPicker = false } } }
        }
        .presentationDetents([.medium, .large])
    }

    private func detailSheet(_ deal: Deal) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ZStack {
                    LinearGradient(colors: categoryStyle(for: deal).colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                    Image(systemName: deal.symbol.isEmpty ? categoryStyle(for: deal).symbol : deal.symbol)
                        .font(.system(size: 43, weight: .semibold)).foregroundStyle(.white)
                        .shadow(color: .black.opacity(0.18), radius: 5, y: 3)
                }.frame(height: 160).clipShape(RoundedRectangle(cornerRadius: 22))
                Text(displayOffer(deal).uppercased(with: appLocale)).font(.system(size: 11, weight: .heavy)).tracking(0.8).foregroundStyle(green)
                Text(deal.name).font(.system(size: 24, weight: .bold, design: .rounded)).foregroundStyle(ink)
                Label(localize(deal.category), systemImage: "tag").font(.system(size: 13, weight: .medium)).foregroundStyle(muted)
                Text(localize("terms_\(deal.id.hasPrefix("web-") ? "remote" : deal.id)")).font(.system(size: 14)).foregroundStyle(ink).fixedSize(horizontal: false, vertical: true)
                Label(deal.address, systemImage: "mappin.and.ellipse").font(.system(size: 13, weight: .medium)).foregroundStyle(ink).fixedSize(horizontal: false, vertical: true)
                if !deal.phone.isEmpty {
                    Label(deal.phone, systemImage: "phone").font(.system(size: 13, weight: .medium)).foregroundStyle(ink)
                }
                verificationSection(for: deal)
                reviewsSection(for: deal)
                HStack(spacing: 10) {
                    Button { toggleSaved(deal) } label: {
                        Label(savedIDs.contains(deal.id) ? "Saxlanılıb" : "Saxla", systemImage: savedIDs.contains(deal.id) ? "heart.fill" : "heart")
                            .font(.system(size: 13, weight: .bold)).foregroundStyle(.white).frame(maxWidth: .infinity).frame(height: 48).background(green, in: RoundedRectangle(cornerRadius: 13))
                    }.buttonStyle(.plain)
                    Link(destination: mapsURL(for: deal)) {
                        Label("Marşrut", systemImage: "arrow.triangle.turn.up.right.diamond").font(.system(size: 13, weight: .bold)).foregroundStyle(green)
                            .frame(maxWidth: .infinity).frame(height: 48).background(green.opacity(0.09), in: RoundedRectangle(cornerRadius: 13))
                    }
                }
                HStack(spacing: 10) {
                    Link(destination: URL(string: "tel:\(deal.phone)")!) {
                        Label("Zəng et", systemImage: "phone.fill").font(.system(size: 13, weight: .bold)).foregroundStyle(ink)
                            .frame(maxWidth: .infinity).frame(height: 46).background(card, in: RoundedRectangle(cornerRadius: 13))
                    }
                    Link(destination: URL(string: deal.sourceURL)!) {
                        Label("Mənbəyə bax", systemImage: "arrow.up.right.square").font(.system(size: 13, weight: .bold)).foregroundStyle(ink)
                            .frame(maxWidth: .infinity).frame(height: 46).background(card, in: RoundedRectangle(cornerRadius: 13))
                    }
                }
                ShareLink(item: shareText(for: deal)) {
                    Label("Dostuna göndər", systemImage: "square.and.arrow.up")
                        .font(.system(size: 13, weight: .bold)).foregroundStyle(green)
                        .frame(maxWidth: .infinity).frame(height: 46).background(green.opacity(0.09), in: RoundedRectangle(cornerRadius: 13))
                }
                Text("\(localize("Mənbə")): \(deal.sourceName)").font(.system(size: 11, weight: .medium)).foregroundStyle(muted)
                Spacer(minLength: 10)
            }.padding(22).padding(.top, 10)
        }
        .background(paper.ignoresSafeArea())
        .presentationDetents([.medium, .large])
    }

    private func verificationSection(for deal: Deal) -> some View {
        let checkedAt = deal.sourceName == "TələbəSən" ? ISO8601DateFormatter().date(from: lastSourceCheck) : nil
        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: checkedAt == nil ? "clock" : "checkmark.seal.fill")
                    .foregroundStyle(checkedAt == nil ? .orange : .green)
                VStack(alignment: .leading, spacing: 3) {
                    Text(checkedAt == nil ? "Mənbəni yoxlamaq lazımdır" : "Mənbə son yoxlanış")
                        .font(.system(size: 12, weight: .semibold)).foregroundStyle(ink)
                    if let checkedAt {
                        Text(formatDate(checkedAt, time: true))
                            .font(.system(size: 11)).foregroundStyle(muted)
                    } else {
                        Text("Endirim şərtlərini istifadə etməzdən əvvəl məkandan dəqiqləşdirin.")
                            .font(.system(size: 10)).foregroundStyle(muted)
                    }
                }
                Spacer()
                if deal.sourceName == "TələbəSən" {
                    Button { Task { await refreshDeals() } } label: {
                        Label("İndi yoxla", systemImage: "arrow.clockwise")
                            .font(.system(size: 11, weight: .semibold)).foregroundStyle(green)
                    }.disabled(isRefreshing)
                } else {
                    Link(destination: URL(string: deal.sourceURL)!) {
                        Label("Mənbəni aç", systemImage: "arrow.up.right.square")
                            .font(.system(size: 11, weight: .semibold)).foregroundStyle(green)
                    }
                }
            }
            Button {
                var reports = staleReportIDs
                if reports.contains(deal.id) { reports.remove(deal.id) } else { reports.insert(deal.id) }
                staleReportsJSON = String(data: (try? JSONEncoder().encode(reports.sorted())) ?? Data("[]".utf8), encoding: .utf8) ?? "[]"
            } label: {
                Label(staleReportIDs.contains(deal.id) ? "Fürsət köhnə kimi işarələndi" : "Fürsət artıq keçərli deyil",
                      systemImage: staleReportIDs.contains(deal.id) ? "checkmark.circle.fill" : "exclamationmark.triangle")
                    .font(.system(size: 12, weight: .semibold)).foregroundStyle(staleReportIDs.contains(deal.id) ? .orange : ink)
            }
            Text("Bu bildiriş hazırda yalnız bu cihazda saxlanır.")
                .font(.system(size: 10)).foregroundStyle(muted)
        }
        .padding(13).frame(maxWidth: .infinity, alignment: .leading)
        .background(card, in: RoundedRectangle(cornerRadius: 15))
    }

    private var staleReportIDs: Set<String> {
        Set((try? JSONDecoder().decode([String].self, from: Data(staleReportsJSON.utf8))) ?? [])
    }

    private var allVenueReviews: [String: [VenueReview]] {
        (try? JSONDecoder().decode([String: [VenueReview]].self, from: Data(venueReviewsJSON.utf8))) ?? [:]
    }

    private func reviewsSection(for deal: Deal) -> some View {
        let reviews = allVenueReviews[deal.id] ?? []
        let average = reviews.isEmpty ? nil : Double(reviews.map(\.rating).reduce(0, +)) / Double(reviews.count)
        return VStack(alignment: .leading, spacing: 13) {
            HStack(alignment: .firstTextBaseline) {
                Text("İstifadəçi rəyləri").font(.system(size: 17, weight: .bold, design: .rounded)).foregroundStyle(ink)
                Spacer()
                if let average {
                    Label(formatRating(average), systemImage: "star.fill")
                        .font(.system(size: 14, weight: .bold)).foregroundStyle(.orange)
                    Text("(\(reviews.count))").font(.system(size: 11)).foregroundStyle(muted)
                } else {
                    Text("Hələ rəy yoxdur").font(.system(size: 11, weight: .medium)).foregroundStyle(muted)
                }
            }
            if reviews.isEmpty {
                Text("Məkana gedən ilk istifadəçi olub təcrübəni paylaşın.")
                    .font(.system(size: 12)).foregroundStyle(muted)
            } else {
                ForEach(reviews.sorted { $0.createdAt > $1.createdAt }) { review in
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(review.author.isEmpty ? localize("İstifadəçi") : review.author).font(.system(size: 12, weight: .semibold)).foregroundStyle(ink)
                            Spacer()
                            Label("\(review.rating)", systemImage: "star.fill").font(.system(size: 11, weight: .semibold)).foregroundStyle(.orange)
                            Text(formatDate(review.createdAt, time: false)).font(.system(size: 10)).foregroundStyle(muted)
                        }
                        Text(review.text).font(.system(size: 12)).foregroundStyle(ink).fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(11).frame(maxWidth: .infinity, alignment: .leading)
                    .background(paper, in: RoundedRectangle(cornerRadius: 12))
                }
            }
            HStack(spacing: 5) {
                ForEach(1...5, id: \.self) { value in
                    Button { reviewRating = value } label: {
                        Image(systemName: value <= reviewRating ? "star.fill" : "star")
                            .font(.system(size: 22)).foregroundStyle(value <= reviewRating ? .orange : muted)
                            .frame(width: 34, height: 36)
                    }.buttonStyle(.plain).accessibilityLabel(String(format: localize("%@ ulduz"), "\(value)"))
                }
                Spacer()
            }
            TextField("Məkan barədə qısa rəy yazın", text: $reviewDraft, axis: .vertical)
                .lineLimit(2...4).padding(11).background(paper, in: RoundedRectangle(cornerRadius: 12))
            Button { addReview(for: deal) } label: {
                Label("Rəyini paylaş", systemImage: "paperplane.fill")
                    .font(.system(size: 13, weight: .bold)).frame(maxWidth: .infinity).frame(height: 44)
                    .foregroundStyle(.white).background(green, in: RoundedRectangle(cornerRadius: 12))
            }
            .disabled(reviewDraft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            if !reviewStatus.isEmpty {
                Text(LocalizedStringKey(reviewStatus)).font(.system(size: 10)).foregroundStyle(muted)
            } else {
                Text("Rəylər bu cihazda saxlanır; digər istifadəçilərə açıq deyil.")
                    .font(.system(size: 10)).foregroundStyle(muted)
            }
        }
        .padding(14).background(card, in: RoundedRectangle(cornerRadius: 17))
    }

    private func addReview(for deal: Deal) {
        let text = reviewDraft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        if reviewerID.isEmpty { reviewerID = UUID().uuidString }
        var reviews = allVenueReviews
        var venueReviews = reviews[deal.id] ?? []
        venueReviews.removeAll { $0.reviewerID == reviewerID }
        let entry = VenueReview(id: UUID(), reviewerID: reviewerID, author: profileName.trimmingCharacters(in: .whitespacesAndNewlines), rating: reviewRating, text: text, createdAt: Date())
        venueReviews.insert(entry, at: 0)
        reviews[deal.id] = venueReviews
        guard let data = try? JSONEncoder().encode(reviews), let value = String(data: data, encoding: .utf8) else { return }
        venueReviewsJSON = value
        reviewDraft = ""
        reviewStatus = "Rəy bu cihazda saxlanıldı."
    }

    private func formatDate(_ date: Date, time: Bool) -> String {
        let formatter = DateFormatter()
        formatter.locale = appLocale
        formatter.dateStyle = .medium
        formatter.timeStyle = time ? .short : .none
        return formatter.string(from: date)
    }

    private func formatRating(_ rating: Double) -> String {
        let formatter = NumberFormatter()
        formatter.locale = appLocale
        formatter.numberStyle = .decimal
        formatter.minimumFractionDigits = 1
        formatter.maximumFractionDigits = 1
        return formatter.string(from: NSNumber(value: rating)) ?? "\(rating)"
    }

    private func mapsURL(for deal: Deal) -> URL {
        var components = URLComponents(string: "https://maps.apple.com/")!
        components.queryItems = [URLQueryItem(name: "q", value: "\(deal.name), \(deal.address)")]
        return components.url!
    }

    private func toggleSaved(_ deal: Deal) {
        var ids = savedIDs
        if ids.contains(deal.id) { ids.remove(deal.id) } else { ids.insert(deal.id) }
        savedIDsJSON = String(data: (try? JSONEncoder().encode(ids.sorted())) ?? Data("[]".utf8), encoding: .utf8) ?? "[]"
    }

    private func shareText(for deal: Deal) -> String {
        "\(deal.name) — \(displayOffer(deal))\n\(deal.address)\n\(localize("terms_\(deal.id.hasPrefix("web-") ? "remote" : deal.id)"))\n\(localize("Mənbə")): \(deal.sourceURL)"
    }

    private func displayOffer(_ deal: Deal) -> String {
        if let range = deal.offer.range(of: #"\d{1,3}(?:\s*[–-]\s*\d{1,3})?\s*%"#, options: .regularExpression) {
            let amount = String(deal.offer[range]).replacingOccurrences(of: " ", with: "")
            return String(format: localize("%@ endirim"), amount)
        }
        return localize(deal.offer)
    }

    private func localize(_ key: String) -> String {
        let selectedCode = languageCode == "system" ? (Locale.autoupdatingCurrent.language.languageCode?.identifier ?? "az") : languageCode
        guard let path = Bundle.main.path(forResource: selectedCode, ofType: "lproj"), let bundle = Bundle(path: path) else {
            return Bundle.main.localizedString(forKey: key, value: key, table: nil)
        }
        return bundle.localizedString(forKey: key, value: key, table: nil)
    }

    private func isOpenNow(_ deal: Deal) -> Bool {
        guard deal.id == "dirdir" else { return false }
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Asia/Baku") ?? .current
        let hour = calendar.component(.hour, from: Date())
        return (11..<23).contains(hour)
    }

    private func notifyNewOffers(_ count: Int) async {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()
        guard settings.authorizationStatus == .authorized else { return }
        let content = UNMutableNotificationContent()
        content.title = localize("New offers nearby")
        content.body = String(format: localize("%@ offers were updated. Open FürsətTap to see them."), "\(count)")
        content.sound = .default
        let request = UNNotificationRequest(identifier: "fursettap.new-offers.\(UUID().uuidString)", content: content, trigger: nil)
        try? await center.add(request)
    }

    @MainActor private func refreshDeals() async {
        guard !isRefreshing else { return }
        isRefreshing = true
        refreshStatus = localize("Mənbə yoxlanır…")
        defer { isRefreshing = false }
        do {
            let updated = try await OfferSource.refresh(from: URL(string: sourceURL)!, using: currentDeals)
            guard !updated.isEmpty else { throw URLError(.cannotParseResponse) }
            let previousOffers = Dictionary(currentDeals.map { ($0.id, $0.offer) }, uniquingKeysWith: { first, _ in first })
            let changed = updated.filter { previousOffers[$0.id] != $0.offer }
            currentDeals = updated
            lastSourceCheck = ISO8601DateFormatter().string(from: Date())
            refreshStatus = String(format: localize("Mənbə yeniləndi · %@ fürsət"), "\(updated.count)")
            if newOfferAlerts && !changed.isEmpty { await notifyNewOffers(changed.count) }
            if selectedTab == "Xəritə" { await geocodeVisibleDeals() }
        } catch {
            refreshStatus = localize("Mənbəyə qoşulmaq olmadı · saxlanmış təkliflər göstərilir")
        }
    }

    private func resetMap() {
        mapPosition = .region(MKCoordinateRegion(center: CLLocationCoordinate2D(latitude: 40.374, longitude: 49.843), span: MKCoordinateSpan(latitudeDelta: 0.085, longitudeDelta: 0.105)))
    }

    @MainActor private func geocodeVisibleDeals() async {
        guard !mapIsLoading else { return }
        mapIsLoading = true
        defer { mapIsLoading = false }
        let missing = visibleDeals.filter { mapCoordinates[$0.id] == nil }
        for deal in missing {
            guard !Task.isCancelled else { return }
            let geocoder = CLGeocoder()
            if let result = try? await geocoder.geocodeAddressString("\(deal.address), Azerbaijan"), let coordinate = result.first?.location?.coordinate {
                mapCoordinates[deal.id] = coordinate
            }
        }
    }
}

private struct NotificationSettingsView: View {
    @AppStorage("fursettap.dailyReminder") private var dailyReminder = false
    @AppStorage("fursettap.newOfferAlerts") private var newOfferAlerts = false
    @State private var status = "Hər gün saat 10:00-da xatırlatma göndərilir."

    var body: some View {
        NavigationStack {
            Form {
                Section("Xatırlatma") {
                    Toggle("Gündəlik fürsət xatırlatması", isOn: $dailyReminder)
                        .onChange(of: dailyReminder) { _, enabled in updateReminder(enabled) }
                    Toggle("Yeni endirim çıxanda bildiriş al", isOn: $newOfferAlerts)
                        .onChange(of: newOfferAlerts) { _, enabled in updateNewOfferAlerts(enabled) }
                    Text(LocalizedStringKey(status)).font(.footnote).foregroundStyle(.secondary)
                }
                Section {
                    Text("Bu, yalnız telefonda yerli xatırlatma qurur. Yeni endirimlər barədə avtomatik push bildirişi üçün tətbiqin server xidməti lazımdır.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Bildirişlər")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Bağla") { dismiss() } } }
        }
        .presentationDetents([.medium, .large])
    }

    @Environment(\.dismiss) private var dismiss

    private func localize(_ key: String) -> String {
        let language = UserDefaults.standard.string(forKey: "fursettap.language") ?? "system"
        let code = language == "system" ? (Locale.autoupdatingCurrent.language.languageCode?.identifier ?? "az") : language
        guard let path = Bundle.main.path(forResource: code, ofType: "lproj"), let bundle = Bundle(path: path) else {
            return Bundle.main.localizedString(forKey: key, value: key, table: nil)
        }
        return bundle.localizedString(forKey: key, value: key, table: nil)
    }

    private func updateNewOfferAlerts(_ enabled: Bool) {
        guard enabled else { return }
        Task {
            let granted = (try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound])) ?? false
            if !granted {
                await MainActor.run { newOfferAlerts = false; status = "Bildiriş icazəsi verilmədi. iPhone Settings-dən aktiv edə bilərsiniz." }
            } else {
                await MainActor.run { status = "Yeni təkliflər yeniləmə zamanı tapılsa bildiriş göndəriləcək." }
            }
        }
    }

    private func updateReminder(_ enabled: Bool) {
        let center = UNUserNotificationCenter.current()
        Task {
            if enabled {
                let granted = (try? await center.requestAuthorization(options: [.alert, .sound])) ?? false
                guard granted else {
                    await MainActor.run { dailyReminder = false; status = "Bildiriş icazəsi verilmədi. iPhone Settings-dən aktiv edə bilərsiniz." }
                    return
                }
                let content = UNMutableNotificationContent()
                content.title = "FürsətTap"
                content.body = localize("Bu gün üçün yaxınlıqdakı fürsətlərə bax.")
                content.sound = .default
                var time = DateComponents()
                time.hour = 10
                time.minute = 0
                let trigger = UNCalendarNotificationTrigger(dateMatching: time, repeats: true)
                let request = UNNotificationRequest(identifier: "fursettap.daily-reminder", content: content, trigger: trigger)
                try? await center.add(request)
                await MainActor.run { status = "Gündəlik xatırlatma saat 10:00-a quruldu." }
            } else {
                center.removePendingNotificationRequests(withIdentifiers: ["fursettap.daily-reminder"])
                await MainActor.run { status = "Gündəlik xatırlatma söndürüldü." }
            }
        }
    }
}

private struct AppSettingsView: View {
    @Binding var languageCode: String
    @Binding var theme: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Dil") {
                    Picker("Tətbiq dili", selection: $languageCode) {
                        Text("Sistem dili").tag("system")
                        Text("Azərbaycan dili").tag("az")
                        Text("Русский").tag("ru")
                        Text("English").tag("en")
                        Text("Türkçe").tag("tr")
                    }
                }
                Section("Görünüş") {
                    Picker("Tema", selection: $theme) {
                        Text("Sistem ayarı").tag("system")
                        Text("Açıq").tag("light")
                        Text("Tünd").tag("dark")
                    }
                }
                Section {
                    Text("Sistem dili seçildikdə FürsətTap iPhone-un dil ayarına uyğunlaşır.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Dil və görünüş")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Bağla") { dismiss() } } }
        }
        .presentationDetents([.medium])
    }
}

private struct OfferSuggestionView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var business = ""
    @State private var title = ""
    @State private var offer = ""
    @State private var address = ""
    @State private var contact = ""
    @State private var website = ""

    private var message: String {
        "FürsətTap üçün yeni fürsət təklifi\nMəkan: \(business)\nFürsət: \(title)\nEndirim/şərt: \(offer)\nÜnvan: \(address)\nƏlaqə: \(contact)\nSayt/sosial media: \(website)"
    }
    private var isValid: Bool { !business.isEmpty && !title.isEmpty && !offer.isEmpty && !address.isEmpty && !contact.isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                Section("Fürsətin məlumatları") {
                    TextField("Məkanın adı", text: $business)
                    TextField("Fürsətin başlığı", text: $title)
                    TextField("Endirim və şərtlər", text: $offer, axis: .vertical).lineLimit(2...4)
                    TextField("Tam ünvan", text: $address)
                    TextField("Telefon və ya əlaqə", text: $contact).keyboardType(.phonePad)
                    TextField("Sayt və ya Instagram", text: $website).keyboardType(.URL).textInputAutocapitalization(.never)
                }
                Section {
                    ShareLink(item: message) {
                        Label("Müraciəti paylaş", systemImage: "square.and.arrow.up")
                    }
                    .disabled(!isValid)
                    Text("Müraciətiniz paylaşım vərəqində açılacaq. Qəbuldan əvvəl məlumatlar yoxlanmalıdır.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Fürsət təklif et")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Bağla") { dismiss() } } }
        }
        .presentationDetents([.large])
    }
}

private struct SponsorApplicationView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var business = ""
    @State private var contact = ""
    @State private var adText = ""
    @State private var website = ""
    @State private var selectedProductID = "az.fursettap.sponsor.week"
    @State private var products: [Product] = []
    @State private var paymentComplete = false
    @State private var status = ""
    @State private var isPurchasing = false

    private let plans: [(id: String, title: String, detail: String)] = [
        ("az.fursettap.sponsor.week", "7 günlük sponsorlu yer", "Kəşf et səhifəsində sponsor kartı"),
        ("az.fursettap.sponsor.month", "30 günlük sponsorlu yer", "Daha uzun tanıtım müddəti")
    ]

    private var selectedProduct: Product? { products.first { $0.id == selectedProductID } }
    private var isValid: Bool { !business.isEmpty && !contact.isEmpty && !adText.isEmpty }
    private var shareMessage: String {
        "FürsətTap sponsorlu reklam müraciəti\nBiznes: \(business)\nƏlaqə: \(contact)\nReklam mətni: \(adText)\nSayt/sosial media: \(website)\nPaket: \(plans.first(where: { $0.id == selectedProductID })?.title ?? selectedProductID)\nÖdəniş: təsdiqlənib"
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Biznes məlumatları") {
                    TextField("Biznesin adı", text: $business)
                    TextField("Əlaqə e-poçtu və ya telefonu", text: $contact)
                    TextField("Reklam mətni", text: $adText, axis: .vertical).lineLimit(3...5)
                    TextField("Sayt və ya Instagram", text: $website).keyboardType(.URL).textInputAutocapitalization(.never)
                }
                Section("Sponsor paketi") {
                    ForEach(plans, id: \.id) { plan in
                        Button { selectedProductID = plan.id } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(LocalizedStringKey(plan.title)).font(.system(size: 14, weight: .semibold))
                                    Text(LocalizedStringKey(plan.detail)).font(.system(size: 11)).foregroundStyle(.secondary)
                                }
                                Spacer()
                                if let product = products.first(where: { $0.id == plan.id }) {
                                    Text(product.displayPrice).font(.system(size: 14, weight: .bold))
                                } else {
                                    Text("—").foregroundStyle(.secondary)
                                }
                                if selectedProductID == plan.id { Image(systemName: "checkmark.circle.fill").foregroundStyle(.green) }
                            }
                        }.buttonStyle(.plain).foregroundStyle(.primary)
                    }
                    if products.isEmpty {
                        Text("Ödəniş məhsulları Xcode StoreKit test konfiqurasiyasında və App Store Connect-də yaradılmalıdır.")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                }
                Section {
                    Button {
                        Task { await purchaseSelectedPackage() }
                    } label: {
                        HStack {
                            Spacer()
                            if isPurchasing { ProgressView() }
                            else { Label("Paket üçün ödəniş et", systemImage: "creditcard") }
                            Spacer()
                        }
                    }
                    .disabled(!isValid || selectedProduct == nil || isPurchasing || paymentComplete)

                    if !status.isEmpty { Text(LocalizedStringKey(status)).font(.footnote).foregroundStyle(.secondary) }
                    if paymentComplete {
                        ShareLink(item: shareMessage) {
                            Label("Ödənilmiş müraciəti paylaş", systemImage: "square.and.arrow.up")
                        }
                        Text("Ödəniş Xcode/App Store məhsulunu təsdiqləyir. Reklam dərc olunmazdan əvvəl FürsətTap tərəfindən yoxlanmalıdır.")
                            .font(.footnote).foregroundStyle(.secondary)
                    }
                }
                Section {
                    Text("Reklamlar sponsorlu kimi işarələnir. Real ödəniş üçün bu məhsullar App Store Connect-də yaradılmalı, müraciət isə qəbul sisteminə göndərilməlidir.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Sponsorlu reklam")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Bağla") { dismiss() } } }
            .task { await loadProducts() }
        }
        .presentationDetents([.large])
    }

    @MainActor private func loadProducts() async {
        do {
            products = try await Product.products(for: plans.map(\.id))
            if products.isEmpty { status = "StoreKit məhsulları bu quruluşda tapılmadı." }
        } catch {
            status = "Paket qiymətlərini yükləmək mümkün olmadı."
        }
    }

    @MainActor private func purchaseSelectedPackage() async {
        guard let product = selectedProduct else { return }
        isPurchasing = true
        defer { isPurchasing = false }
        do {
            switch try await product.purchase() {
            case .success(let verification):
                switch verification {
                case .verified(let transaction):
                    await transaction.finish()
                    paymentComplete = true
                    status = "Ödəniş təsdiqləndi. Müraciətinizi paylaşa bilərsiniz."
                case .unverified:
                    status = "Ödəniş Apple tərəfindən təsdiqlənmədi."
                }
            case .pending:
                status = "Ödəniş təsdiqi gözlənilir."
            case .userCancelled:
                status = "Ödəniş ləğv edildi."
            @unknown default:
                status = "Ödəniş tamamlanmadı."
            }
        } catch {
            status = "Ödəniş zamanı xəta baş verdi. Yenidən cəhd edin."
        }
    }
}

private enum OfferSource {
    static func refresh(from url: URL, using existing: [Deal]) async throws -> [Deal] {
        var request = URLRequest(url: url)
        request.setValue("FürsətTap iOS app", forHTTPHeaderField: "User-Agent")
        request.cachePolicy = .reloadIgnoringLocalCacheData
        let (data, response) = try await URLSession.shared.data(for: request)
        guard (response as? HTTPURLResponse)?.statusCode == 200,
              let html = String(data: data, encoding: .utf8) else { throw URLError(.badServerResponse) }
        let parsed = parse(html: html, existing: existing)
        guard parsed.count >= 3 else { throw URLError(.cannotParseResponse) }
        return parsed
    }

    private static func parse(html: String, existing: [Deal]) -> [Deal] {
        let pattern = "(?is)<h[2-5][^>]*>(.*?)</h[2-5]>(.*?)(?=<h[2-5][^>]*>|$)"
        guard let expression = try? NSRegularExpression(pattern: pattern) else { return [] }
        let nsHTML = html as NSString
        let matches = expression.matches(in: html, range: NSRange(location: 0, length: nsHTML.length))
        var result: [Deal] = []
        for match in matches {
            guard match.numberOfRanges > 2 else { continue }
            let name = clean(nsHTML.substring(with: match.range(at: 1)))
            let body = clean(nsHTML.substring(with: match.range(at: 2)))
            guard name.count > 2, name.count < 90 else { continue }
            let lines = body.split(whereSeparator: \.isNewline).map(String.init)
            guard let offerLine = lines.first(where: { $0.range(of: #"\d{1,3}\s*%"#, options: .regularExpression) != nil }) else { continue }
            let offer = offerLine.trimmingCharacters(in: .whitespacesAndNewlines)
            let address = lines.first(where: { $0.localizedCaseInsensitiveContains("📍") })?
                .replacingOccurrences(of: "📍", with: "").trimmingCharacters(in: .whitespacesAndNewlines)
            let phone = lines.first(where: { $0.range(of: #"\+?\d[\d\s()\-]{7,}\d"#, options: .regularExpression) != nil })
            if let seed = existing.first(where: { normalized($0.name) == normalized(name) }) {
                result.append(Deal(id: seed.id, name: seed.name, category: seed.category, district: address.map(district(from:)) ?? seed.district, address: address ?? seed.address, offer: offer, terms: seed.terms, phone: phone.map(normalizePhone) ?? seed.phone, sourceName: seed.sourceName, sourceURL: seed.sourceURL, symbol: seed.symbol, colors: seed.colors))
            } else {
                let category = categoryFor(body)
                let phoneValue = phone.map(normalizePhone) ?? ""
                let id = "web-" + normalized(name).replacingOccurrences(of: " ", with: "-")
                let terms = "Mənbədə \(offer) kimi göstərilib. Endirimin tətbiq şərtlərini istifadə etməzdən əvvəl məkanla dəqiqləşdirin."
                result.append(Deal(id: id, name: name, category: category, district: address.map(district(from:)) ?? "Bakı", address: address ?? "Bakı", offer: offer, terms: terms, phone: phoneValue, sourceName: "TələbəSən", sourceURL: sourceURL, symbol: "tag.fill", colors: [Color(red: 0.16, green: 0.35, blue: 0.31), Color(red: 0.36, green: 0.58, blue: 0.46)]))
            }
        }
        // Keep the verified starter entries that the source page did not render
        // into parseable headings (including DırDır, which has its own source).
        // This prevents a partial HTML response from emptying the live list.
        let parsedIDs = Set(result.map(\.id))
        result.append(contentsOf: existing.filter { !parsedIDs.contains($0.id) })
        var ids = Set<String>()
        return result.filter { ids.insert($0.id).inserted }
    }

    private static func clean(_ html: String) -> String {
        var value = html
        value = replacing(#"(?is)<(script|style)[^>]*>.*?</\1>"#, in: value, with: "\n")
        value = replacing(#"(?i)<(br|/p|/div|/li|/h[1-6]|/section|/article)[^>]*>"#, in: value, with: "\n")
        value = replacing(#"<[^>]+>"#, in: value, with: " ")
        value = value.replacingOccurrences(of: "&nbsp;", with: " ")
            .replacingOccurrences(of: "&#160;", with: " ")
            .replacingOccurrences(of: "&amp;", with: "&")
            .replacingOccurrences(of: "&quot;", with: "\"")
            .replacingOccurrences(of: "&#39;", with: "'")
            .replacingOccurrences(of: "&ndash;", with: "–")
            .replacingOccurrences(of: "&mdash;", with: "—")
        value = replacing(#"&#(\d+);"#, in: value) { match in
            guard let number = Int(match) else { return "" }
            return UnicodeScalar(number).map(String.init) ?? ""
        }
        return value.split(whereSeparator: \.isNewline).map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { !$0.isEmpty }.joined(separator: "\n")
    }

    private static func replacing(_ pattern: String, in value: String, with template: String) -> String {
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return value }
        return regex.stringByReplacingMatches(in: value, range: NSRange(location: 0, length: (value as NSString).length), withTemplate: template)
    }

    private static func replacing(_ pattern: String, in value: String, transform: (String) -> String) -> String {
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return value }
        let nsValue = value as NSString
        let matches = regex.matches(in: value, range: NSRange(location: 0, length: nsValue.length)).reversed()
        var result = value
        for match in matches {
            guard match.numberOfRanges > 1 else { continue }
            let range = match.range(at: 1)
            result = (result as NSString).replacingCharacters(in: range, with: transform(nsValue.substring(with: range)))
        }
        return result
    }

    private static func normalized(_ value: String) -> String {
        value.folding(options: [.diacriticInsensitive, .caseInsensitive], locale: Locale(identifier: "az"))
            .filter { $0.isLetter || $0.isNumber || $0.isWhitespace }.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private static func normalizePhone(_ value: String) -> String {
        let digits = value.filter(\.isNumber)
        if digits.hasPrefix("994") { return "+\(digits)" }
        if digits.hasPrefix("0") { return "+994" + digits.dropFirst() }
        return digits.isEmpty ? value : "+994\(digits)"
    }

    private static func categoryFor(_ body: String) -> String {
        if body.localizedCaseInsensitiveContains("geyim") || body.localizedCaseInsensitiveContains("alış") { return "Alış-veriş" }
        if body.localizedCaseInsensitiveContains("əyləncə") { return "Əyləncə" }
        if body.localizedCaseInsensitiveContains("restoran") || body.localizedCaseInsensitiveContains("cafe") { return "Kafe" }
        return "Xidmət"
    }

    private static func district(from address: String) -> String {
        for district in areas.dropFirst() where address.localizedCaseInsensitiveContains(district) { return district }
        return "Bakı"
    }
}
