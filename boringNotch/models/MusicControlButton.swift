//
//  MusicControlButton.swift
//  boringNotch
//
//  Created by Alexander on 2025-11-16.
//

import Foundation
import Defaults

enum MusicControlButton: String, CaseIterable, Identifiable, Codable, Defaults.Serializable {
    case shuffle
    case previous
    case playPause
    case next
    case repeatMode
    case volume
    case favorite
    case goBackward
    case goForward
    case none

    var id: String { rawValue }

    static let defaultLayout: [MusicControlButton] = [
        .none,
        .previous,
        .playPause,
        .next,
        .none
    ]

    static let minSlotCount: Int = 3
    static let maxSlotCount: Int = 5

    static let pickerOptions: [MusicControlButton] = [
        .shuffle,
        .previous,
        .playPause,
        .next,
        .repeatMode,
        .favorite,
        .volume,
        .goBackward,
        .goForward
    ]

    var label: String {
        switch self {
        case .shuffle:
            return NSLocalizedString("Shuffle", comment: "")
        case .previous:
            return NSLocalizedString("Previous", comment: "")
        case .playPause:
            return NSLocalizedString("Play/Pause", comment: "")
        case .next:
            return NSLocalizedString("Next", comment: "")
        case .repeatMode:
            return NSLocalizedString("Repeat", comment: "")
        case .volume:
            return NSLocalizedString("Volume", comment: "")
        case .favorite:
            return NSLocalizedString("Favorite", comment: "")
        case .goBackward:
            return NSLocalizedString("Backward 15s", comment: "")
        case .goForward:
            return NSLocalizedString("Forward 15s", comment: "")
        case .none:
            return NSLocalizedString("Empty slot", comment: "")
        }
    }

    var iconName: String {
        switch self {
        case .shuffle:
            return "shuffle"
        case .previous:
            return "backward.fill"
        case .playPause:
            return "playpause"
        case .next:
            return "forward.fill"
        case .repeatMode:
            return "repeat"
        case .volume:
            return "speaker.wave.2.fill"
        case .favorite:
            return "heart"
        case .goBackward:
            return "gobackward.15"
        case .goForward:
            return "goforward.15"
        case .none:
            return ""
        }
    }

    var prefersLargeScale: Bool {
        self == .playPause
    }
}
