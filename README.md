# 🚨 SAR TRACKER PRO
## Search & Rescue Operations Tracking Application

### Features

✅ **Contact Entry Screen**
- Easy name & phone number registration
- For case reporters and coordinators
- Simple form validation

✅ **Volunteer Registration**
- Join active search operations
- Real-time location sharing
- Multi-case support

✅ **GPS & Mapping**
- Real-time pinpoint location tracking
- Google Maps integration
- Hybrid map view (satellite + terrain)

✅ **Safe Zone Visualization**
- Green circles marking search areas
- Customizable radius (default 500m)
- Works for any missing case type:
  - Urban missing persons
  - Rural/remote areas
  - Hikers and outdoor activities
  - Children and elderly

✅ **Multi-Use Capabilities**
- Support for various case types
- Works in urban, rural, and remote areas
- Scalable volunteer coordination

✅ **Connectivity**
- Dual-mode: WiFi + Cellular
- Smart fallback system
- Offline case storage (local database)
- Auto-sync when connection available
- Real-time location updates

✅ **Search Location Features**
- Interactive map selection
- Current location pinpointing
- Distance calculations
- Coordinate display

✅ **Theme**
- Purple color scheme (#7C3AED)
- Modern Material Design 3
- Intuitive user interface

### Tech Stack

- **Framework**: Flutter 3.0+
- **Maps**: Google Maps Flutter
- **Location**: Geolocator
- **Database**: SQLite
- **State Management**: Provider
- **Permissions**: Permission Handler

### Installation

#### Prerequisites
```bash
flutter --version  # Ensure Flutter 3.0+
flutter pub get
```

#### Setup Google Maps API

**Android:**
1. Go to [Google Cloud Console](https://console.cloud.google.com)
2. Create a new project
3. Enable Google Maps Android API
4. Create an API key
5. Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_API_KEY" />
```

**iOS:**
1. Add API key to `ios/Runner/GeneratedPluginRegistrant.m`
2. Update `ios/Podfile` if needed

#### Permissions

The app requires:
- Location (fine & coarse)
- Internet
- Camera
- Network state access

### Usage

1. **Launch App**
   ```bash
   flutter run
   ```

2. **Report a Case**
   - Tap + button
   - Enter reporter name & phone
   - Provide case details & last seen location
   - Auto-pinpoint location with GPS
   - Create case

3. **Join as Volunteer**
   - View active cases in Cases tab
   - Select case to join
   - Tap "Join as Volunteer"
   - Your location is automatically shared

4. **View Search Area**
   - Switch to Map tab
   - See all active cases with red markers
   - Green circles show safe zones (500m radius)
   - Tap markers for case details

### Database Schema

**Cases Table:**
```sql
id, reporterName, reporterPhone, caseDescription,
lastSeenLocation, lastSeenDateTime, latitude, longitude,
status, safeZoneRadius, createdAt
```

**Volunteers Table:**
```sql
id, caseId, userId, latitude, longitude,
joinedAt, status
```

### Connectivity Strategy

**Why Cellular + WiFi?**

**Primary: Cellular (Recommended)**
- ✅ Works in remote/rural areas without WiFi infrastructure
- ✅ Critical for Search & Rescue operations (hikers, rural areas)
- ✅ No WiFi dependency
- ✅ Faster initial connection
- ✅ Better coverage in emergencies

**Secondary: WiFi (Fallback)**
- ✅ Better bandwidth for multiple volunteers
- ✅ Reduces data consumption when available
- ✅ Automatic detection and connection

**Offline Mode**
- ✅ All case data stored locally (SQLite)
- ✅ GPS tracking continues without internet
- ✅ Auto-syncs when connection returns
- ✅ Works in tunnels/caves with GPS-only

### Configuration

**Safe Zone Radius** (default: 500m)
Edit in `lib/models/sar_case.dart` - `safeZoneRadius` parameter

**Theme Colors**
- Primary Purple: `#7C3AED`
- Dark Purple: `#5B21B6`
Edit in `lib/main.dart` ColorScheme

### Troubleshooting

**Google Maps not showing:**
1. Ensure API key is added correctly
2. Enable relevant APIs in Google Cloud Console
3. Check AndroidManifest.xml

**Location not working:**
1. Grant permissions on device settings
2. Enable location services
3. Check `flutter logs` for errors

**WiFi/Cellular issues:**
1. Check network connectivity
2. Verify permissions in manifest
3. Test with offline mode first

### Future Enhancements

- [ ] Real-time volunteer location streaming
- [ ] Push notifications for volunteers
- [ ] Photo/evidence upload
- [ ] Search pattern optimization
- [ ] Weather integration
- [ ] Offline maps download
- [ ] Multi-language support
- [ ] Integration with emergency services
- [ ] Analytics dashboard
- [ ] Bluetooth connectivity for offline areas

### Support

For issues:
1. Check logs: `flutter logs`
2. Enable debug: `flutter run -v`
3. Verify permissions on device
4. Ensure Google Maps API key is valid
5. Test connectivity with WiFi and cellular

### License

MIT License - Free for Search & Rescue organizations

### Author

Developed for Emergency Services & Search & Rescue Operations

---

**Help Save Lives** 🚨📍
