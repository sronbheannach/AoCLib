import Foundation

public struct AoCLib {
	public static func loadInput(fromFile fileUrl: URL) throws -> String {
		guard FileManager.default.fileExists(atPath: fileUrl.absoluteString) else {
			throw Error.inputFileNotFound(fileUrl: fileUrl)
		}
		
		guard let data = FileManager.default.contents(atPath: fileUrl.absoluteString),
			  let input = String(data: data, encoding: .utf8) else {
			throw Error.couldNotReadInputFile(fileUrl: fileUrl)
		}
		
		return input
	}
	
	public static func loadInputLines(fromFile fileUrl: URL) throws -> [String.SubSequence] {
		return try loadInput(fromFile: fileUrl).split(separator: "\n")
	}
	
	public enum Error: Swift.Error {
		case inputFileNotFound(fileUrl: URL)
		case couldNotReadInputFile(fileUrl: URL)
		
		var message: String {
			return switch self {
				case .inputFileNotFound(let url):
					"Input file not found. (\(url))"
				case .couldNotReadInputFile(let url):
					"Could not read input file. (\(url))"
			}
		}
	}
}
