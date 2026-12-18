Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611384;
	b=iMxKsf18SGVyJhPgvqNbBqX6OLPDpJiVDhPOf+h53HipymAQbj1A5HMpyioAuWoEgMEj
	 bEBGPfOJUOqhu4RdjKZ//RHi1nAoQp/MmmFv4nncfEa6FoZNSrLnqyd2w6ahtoSUINRz4
	 it4+kWUjE3JXE8bRs0HFwdfItkEUzPpTNNTf628CvweDEEHCrllxyV+uLQHy0OT3u1PUb
	 e5AfSGKkk1BqBFvEHKkkkN4bMFq9phrp6+Dyo4Gz33B2nKKa1siEoqDWg6EUXWeeBCNXw
	 i/xeufcgRwEs3CxEVShNms355dKNKfbwN08jguyiaMkGpcrPTTXWX6E9t4vLDzDIjJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611384;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=XqPt7w9+0WNwHHjj4WAYV6GgqoqcJliI6I0y5w7Gp9g=;
	b=HZH4ANHOyPDz5fLgCez+f3+7uUGI8bdIZxOyWHPF3VRhA5n0LDV6yEVA8bdAMaobHnLt
	 JKRLTX4jVnHDXcSMZ5dJGZmi/pNYSlkSb0rNU2ctsY0HarIoopPwZabrUBfjlTm8EuRTW
	 9QjyOHmib1krwdAJsVA9WutE7N5ZnLIXCQiddWrfsjVfRNyrBQejTqiEBxPVMsKbsYexf
	 AoLO/z2VF6wCsJD6sSr3/LZ0rLP0Bw+FAngfP/XMRmjLuckn7vq0PZF2cAoRsaEJtuIQW
	 e31iIu44iw4ZZoP8lP9hvGS6DFAndxX7eDbzqq840k+YgezcNM+cYlWDiqYi0rDZPMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUF22eor;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65309606A32D;
	Fri, 18 Dec 2026 16:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUF22eor
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 923401F000DE;
	Fri, 18 Dec 2026 16:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611383;
	bh=XqPt7w9+0WNwHHjj4WAYV6GgqoqcJliI6I0y5w7Gp9g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GUF22eor3MHNbd+9lz9+wGdZ1szBoS+TrmcRETeot3ICk4Tok8fkEalTFGpBkrkRn
	 rx7YX+clakQnLgZSap3bqWyUj4Ggsntf2jIbld4hd73g+SaOeicjwtFDGOMd6WQ1Dt
	 r+ei5a7VfcfwXIqkzdyzViBjx+sw6ilfuzo0SRL2/NlYkTcaDESfFsZb0nY/rGNOk/
	 LsHs/iB9VfSMVVMbwVEwi4dL51u3noHbBTTBM/o3gKg5Cm9zvgx3TM62mFuyGoja/C
	 Ya2XPpnN7rabTESpF+9J9FL2o+rB9ni2lOYhZyaKFz61Rg68L0pyX0Ns+b9M/hmT9a
	 Ao72ojuzjPdZA==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Ian Rogers <irogers@google.com>
Cc: John Garry <john.garry@linux.dev>, Leo Yan <leo.yan@arm.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
References: <20261215234834.2625121-1-irogers@google.com>
Subject: Re: [PATCH v5 00/16] perf: Per-env PMUs, cross-arch CPUID
 matching, and perf_pmu_event cleanup
Message-Id: <179761138325.1878657.13014056408971512539.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:29:43 -0800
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

On Tue, 15 Dec 2026 15:48:17 -0800, Ian Rogers wrote:
> This series collects the shared foundational prerequisites for upcoming
> perf work -- including per-env PMU reconstruction for recorded perf.data
> metrics / 'perf sysinfo' and layered PMU event/metric support -- into a
> self-contained series that can be reviewed and applied independently.
> 
> Prior versions:
>   v4: https://lore.kernel.org/all/20261214234747.2858617-1-irogers@google.com/
>   v3: https://lore.kernel.org/all/20261214171845.152676-1-irogers@google.com/
>   v2: https://lore.kernel.org/all/20261209035943.18788-1-irogers@google.com/
>   v1: https://lore.kernel.org/all/20261208215047.2349040-1-irogers@google.com/
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


