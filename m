Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404778;
	b=mhteRHcGkjK/D6lEQMNJr1e57t9XT3eHANRZWFd7fcqueH2Qdm/dGg1MasbxjFrFSLKX
	 xEtf8beOBZwjubEcLtVw+tIADWWAOnbtgZPM4IeCA24o/hmSlU92CO7EMLex/SoB63w2w
	 7+pxjxLR256Q7tOJaGcZe1MkPL5fnmQcWlAUn+9BCrHihC6bGleAG3tmsBFotsWSCMtkD
	 YtFBoUIzobUhlWHh1XDEGxHRVVp6GZvPtr6+MH9dshiJfwnfgQAUBqDKByM+HFCrbxTID
	 y9M3nr6xLkWpxzK9SGG5PJ2JS2hQysAt6giD6lOY9g9Zvrpb1e6kAoOKDgGtjq0GTwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404778;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=2T2M/GGfvtKQjvKBHs110TqrHRG0+6Q9QoVtp5sCpTk=;
	b=zXRo7p+Q+ICqn0Ex3LaMiPWi+y2Mtxu98+nhByOnQnkgoB/ph+5SgiZAyLNs9b50Z4Fr
	 9f6FV7wip3J9EY9OSmyBLRwLMfw2xrO6fIFfLHUE/y8i25V7ozwlxFDXcmNSy/6ZKHAcn
	 /neRb+tIk9I/DZTANn8JXidrqx0PR8mJkTdFt7GnK9kqBcAcJ57FkXNuz4LQWedkGTmeh
	 vCfjamVo2bJRLRHQkRjFI54wVVDN8ttMYMzvdCULveUQ0UBL0AmvlvFl1oQ7o899ssCnK
	 9XzN0XmG77tp/zbmRUcivM9Oi9vRAA0zQcBDASFYvv28TQLgs/ifSBFUdlRK43Z/vcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIdqoRMO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAE8606A32D
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 17:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIdqoRMO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A48E1F00A12;
	Fri,  4 Dec 2026 17:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404778;
	bh=2T2M/GGfvtKQjvKBHs110TqrHRG0+6Q9QoVtp5sCpTk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cIdqoRMOvebdR66/7UInNGeE+63neNzslm4AlFk9zkqaok2zTQ18ubazPgqIR7Iuz
	 g4TRd6LHmTXtSxnyxEcoLX5vkgEMNXoDEJQ3oO3JOBBNSd34wrWnnmatrTxVcu6Iuw
	 0UssXlUujdViNDGBZwIBKvpLoMgokPRhfSH1m9lFYdZPDuigakV2XpbY84sy4NkgCK
	 gJ/B5Xz116964fnWZp7gQe2pf94RrMxEh7gWKrjKMh13hgVYImSssyNOiLgemqbbt8
	 fZOt8Z8+wKxSH2+ylG1fqdqrCNyXpu22mbkuLQN2upUeyWqKaO7qoKRCyrj5XQ1xA+
	 b9xff02iYuovA==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, James Clark <james.clark@linaro.org>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Clark Williams <williams@redhat.com>, linux-perf-users@vger.kernel.org, 
 Thomas Gleixner <tglx@kernel.org>
In-Reply-To: <20261202121434.2224-1-acme@kernel.org>
References: <20261202121434.2224-1-acme@kernel.org>
Subject: Re: [PATCH v3 00/18] perf tests: Add coverage for the untested
 perf subcommands
Message-Id: <179640477761.2874206.1870561337907330233.b4-ty@b4>
Date: Fri, 04 Dec 2026 09:19:37 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 02 Dec 2026 09:14:16 -0300, Arnaldo Carvalho de Melo wrote:
> The v13 "perf coverage: A harness for perf, and the fixes it found"
> series is posted but still unmerged.  The coverage analysis showed
> that several perf subcommands had no shell test coverage at all, and it
> also caught issues in the existing tests and in perf kmem.  This series
> is that result, made independent of the harness: everything here applies
> to perf-tools-next with nothing from v13, so it can be considered on its
> own while that series is still being reviewed.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


