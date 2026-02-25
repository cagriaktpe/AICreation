//
//  HairstyleType.swift
//  ImageGenerator
//
//  Created by Samet Cagri Aktepe on 5.05.2025.
//

import Foundation

enum HairstyleType: String, CaseIterable {
    // MARK: - Man Hairstyles
    case buzzCut = "BuzzCut"
    case underCut = "UnderCut"
    case pompadour = "Pompadour"
    case slickBack = "SlickBack"
    case curlyShag = "CurlyShag"
    case wavyShag = "WavyShag"
    case fauxHawk = "FauxHawk"
    case spiky = "Spiky"
    case combOver = "CombOver"
    case highTightFade = "HighTightFade"
    case manBun = "ManBun"
    case afro = "Afro"
    case lowFade = "LowFade"
    case undercutLongHair = "UndercutLongHair"
    case twoBlockHaircut = "TwoBlockHaircut"
    case texturedFringe = "TexturedFringe"
    case bluntBowlCut = "BluntBowlCut"
    case longWavyCurtainBangs = "LongWavyCurtainBangs"
    case messyTousled = "MessyTousled"
    case cornrowBraids = "CornrowBraids"
    case longHairTiedUp = "LongHairTiedUp"
    case middleParted = "Middle-parted"
    
    static let manStyles: [HairstyleType] = [
        .buzzCut,
        .underCut,
        .pompadour,
        .slickBack,
        .curlyShag,
        .wavyShag,
        .fauxHawk,
        .spiky,
        .combOver,
        .highTightFade,
        .manBun,
        .afro,
        .lowFade,
        .undercutLongHair,
        .twoBlockHaircut,
        .texturedFringe,
        .bluntBowlCut,
        .longWavyCurtainBangs,
        .messyTousled,
        .cornrowBraids,
        .longHairTiedUp,
        .middleParted
    ]
    
    // MARK: - Woman Hairstyles
    case shortPixieWithShavedSides = "ShortPixieWithShavedSides"
    case shortNeatBob = "ShortNeatBob"
    case doubleBun = "DoubleBun"
    case updo = "Updo"
    case spiked = "Spiked"
    case bowlCut = "bowlCut"
    case chignon = "Chignon"
    case pixieCut = "PixieCut"
    case slickedBack = "SlickedBack"
    case longCurly = "LongCurly"
    case curlyBob = "CurlyBob"
    case stackedCurlsInShortBob = "StackedCurlsInShortBob"
    case sidePartCombOverHairstyleWithHighFade = "SidePartCombOverHairstyleWithHighFade"
    case wavyFrenchBobVibesfrom1920 = "WavyFrenchBobVibesfrom1920"
    case bobCut = "BobCut"
    case shortTwintails = "ShortTwintails"
    case shortCurlyPixie = "ShortCurlyPixie"
    case longStraight = "LongStraight"
    case longWavy = "LongWavy"
    case fishtailBraid = "FishtailBraid"
    case twinBraids = "TwinBraids"
    case ponytail = "Ponytail"
    case dreadlocks = "Dreadlocks"
    case cornrows = "Cornrows"
    case shoulderLengthHair = "ShoulderLengthHair"
    case looseCurlyAfro = "LooseCurlyAfro"
    case longTwintails = "LongTwintails"
    case longHimeCut = "LongHimeCut"
    case boxBraids = "BoxBraids"
    
    static let womanStyles: [HairstyleType] = [
        .shortPixieWithShavedSides,
        .shortNeatBob,
        .doubleBun,
        .updo,
        .spiked,
        .bowlCut,
        .chignon,
        .pixieCut,
        .slickedBack,
        .longCurly,
        .curlyBob,
        .stackedCurlsInShortBob,
        .sidePartCombOverHairstyleWithHighFade,
        .wavyFrenchBobVibesfrom1920,
        .bobCut,
        .shortTwintails,
        .shortCurlyPixie,
        .longStraight,
        .longWavy,
        .fishtailBraid,
        .twinBraids,
        .ponytail,
        .dreadlocks,
        .cornrows,
        .shoulderLengthHair,
        .looseCurlyAfro,
        .longTwintails,
        .longHimeCut,
        .boxBraids
    ]
    
    var description: String {
        switch self {
        case .buzzCut:
            return "Buzz Cut hair"
        case .underCut:
            return "Under Cut hair"
        case .pompadour:
            return "Pompadour hair"
        case .slickBack:
            return "Slick Back hair"
        case .curlyShag:
            return "Curly Shag hair"
        case .wavyShag:
            return "Wavy Shag hair"
        case .fauxHawk:
            return "Faux Hawk hair"
        case .spiky:
            return "Spiky hair"
        case .combOver:
            return "Comb-over hair"
        case .highTightFade:
            return "High and Tight Fade hair"
        case .manBun:
            return "Man Bun hair"
        case .afro:
            return "Afro hair"
        case .lowFade:
            return "Low Fade hair"
        case .undercutLongHair:
            return "Undercut With Long Hair"
        case .twoBlockHaircut:
            return "Two Block Haircut"
        case .texturedFringe:
            return "Textured Fringe Hair"
        case .bluntBowlCut:
            return "Blunt Bowl Cut"
        case .longWavyCurtainBangs:
            return "Long Wavy Curtain Bangs Hair"
        case .messyTousled:
            return "Messy Tousled Hair"
        case .cornrowBraids:
            return "Cornrow Braids hair"
        case .longHairTiedUp:
            return "Long Hair Tied Up Hair"
        case .middleParted:
            return "Middle-parted Hair"
        case .shortPixieWithShavedSides:
            return "Short Pixie With Shaved Sides"
        case .shortNeatBob:
            return "Short neat bob hair"
        case .doubleBun:
            return "Double bun hair"
        case .updo:
            return "Updo hair"
        case .spiked:
            return "Spiked hair"
        case .bowlCut:
            return "Bowl cut hair"
        case .chignon:
            return "Chignon hair"
        case .pixieCut:
            return "Pixie Cut hair"
        case .slickedBack:
            return "Slicked Back hair"
        case .longCurly:
            return "Long curly hair"
        case .curlyBob:
            return "Curly bob hair"
        case .stackedCurlsInShortBob:
            return "Stacked Curls in Short Bob hair"
        case .sidePartCombOverHairstyleWithHighFade:
            return "Side Part Comb-Over Hairstyle With High Fade hair"
        case .wavyFrenchBobVibesfrom1920:
            return "Wavy French Bob Vibes from 1920"
        case .bobCut:
            return "Bob Haircut hair"
        case .shortTwintails:
            return "Short Twintails hair"
        case .shortCurlyPixie:
            return "Short Curly Pixie"
        case .longStraight:
            return "Long straight hair"
        case .longWavy:
            return "Long wavy hair"
        case .fishtailBraid:
            return "Fishtail braid hair"
        case .twinBraids:
            return "Twin Braids hair"
        case .ponytail:
            return "Ponytail hair"
        case .dreadlocks:
            return "Dreadlocks hair"
        case .cornrows:
            return "Cornrows hair"
        case .shoulderLengthHair:
            return "Shoulder Length Straight Hair"
        case .looseCurlyAfro:
            return "Loose Curly Afro hair"
        case .longTwintails:
            return "Long Twintails hair"
        case .longHimeCut:
            return "Long Hime Cut hair"
        case .boxBraids:
            return "Box Braids hair"
        }
    }
        
}
