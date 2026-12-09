use std::{env, fs, io, path::Path, process::{Command, ExitCode}};

fn valid_id(s: &str) -> bool {
    !s.is_empty() && s.len() <= 128 && s.bytes().all(|b| b.is_ascii_lowercase() || b.is_ascii_digit() || b == b'-')
}

fn digest(path: &Path) -> io::Result<String> {
    let output = Command::new("sha256sum").arg("--").arg(path).output()?;
    if !output.status.success() {
        return Err(io::Error::other("sha256sum failed"));
    }
    let text = String::from_utf8(output.stdout).map_err(io::Error::other)?;
    // GNU sha256sum prefixes a backslash when escaping special filenames.
    let hash = text.trim_start_matches('\\').split_whitespace().next().unwrap_or("");
    if hash.len() != 64 || !hash.bytes().all(|b| b.is_ascii_hexdigit()) {
        return Err(io::Error::other("invalid digest output"));
    }
    Ok(hash.to_owned())
}

fn run() -> io::Result<()> {
    let args: Vec<_> = env::args().collect();
    match args.as_slice() {
        [_, command, id] if command == "validate-id" => {
            if valid_id(id) { Ok(()) } else { Err(io::Error::other("invalid source ID")) }
        }
        [_, command, filename] if command == "inspect" => {
            let path = Path::new(filename);
            let metadata = fs::metadata(path)?;
            if !metadata.is_file() || metadata.len() == 0 {
                return Err(io::Error::other("expected a nonempty regular file"));
            }
            println!("{}\t{}", digest(path)?, metadata.len());
            Ok(())
        }
        _ => Err(io::Error::other("usage: lexguard validate-id ID | lexguard inspect FILE")),
    }
}

fn main() -> ExitCode {
    match run() {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => { eprintln!("lexguard: {e}"); ExitCode::FAILURE }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    #[test]
    fn source_ids() {
        for id in ["google-us-tos", "google-123"] { assert!(valid_id(id)); }
        for id in ["", "../secret", "Google", "a/b", "a b", "a\n"] { assert!(!valid_id(id)); }
        assert!(!valid_id(&"a".repeat(129)));
    }
    #[test]
    fn known_sha256() {
        let path = std::env::temp_dir().join(format!("lexguard-test-{}", std::process::id()));
        let mut file = fs::OpenOptions::new().write(true).create_new(true).open(&path).unwrap();
        use std::io::Write;
        file.write_all(b"abc").unwrap();
        drop(file);
        let result = digest(&path);
        fs::remove_file(path).unwrap();
        assert_eq!(result.unwrap(), "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");
    }
}
