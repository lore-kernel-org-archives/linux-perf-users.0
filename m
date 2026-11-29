Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995731;
	b=aWsPoCs514JS0vqRK5zGLAA+YwFZutHY9MHjhpI9pZJ2kBBPHWArIoBxP7kH8eOnrr/M
	 IHN1MTNS6Gj744OgU5NMNgR+RuK0gm8Jk2kApGMyAm7HhDmkZZyfg3r5WKpvy4IWL1Dma
	 y9MV6Ohm363STtFY+1XrIVM70PpTXjVBeX5fVPPo59RV+O0E0r5fT5AQ4qJR099V2PjB+
	 a5F5KQ+IWeSXWvlk+x01ERnl1KDq6JlCPceTJx1xFEzlmYvl1k2yOwiXx0nyUosivoAO/
	 4CFJf0T7V9lYCZhxGFwSm5QyvkxFs/sjbNcEDFuYchfi+coNu9NqcHNA/fYZ0NnkFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995731;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=0YUfp2phG6HcP0iJ+6UNVhOyyyy+hzki/Z6aq03htYM=;
	b=amYaPdvCmL3nH1QRUgbKHZilSUaip46fDT1AM0BpDBMo68laXG+UIENFp7Ax6uN0qWs5
	 locYMXM8Fo+JPhnPzwaYm4SfBExT+d/5ponTDXZSjumOOy4YK6gb80pVf4TBcg1RwUGx2
	 DF0JkD4qkgvmFM3QwXj/0ufwTIhEaeCZraCDvjtUGrXawX02d/E9aVJVMDwWjROuRPBKw
	 2jLLpH6IwUdDF2M097RuXE+UxK2IjlvnziYZYU7NKUJKwt0duUJj7F6grSXfWwQBV5hzk
	 QKI46fwkhU1vczwzpXKpQ9bNSx+/REXi2JiqgZ3MG/q12mQ/hZFKiORkeNOEwwdYTtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvSTmOCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36495606A31C;
	Sun, 29 Nov 2026 23:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SvSTmOCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577BA1F00897;
	Sun, 29 Nov 2026 23:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995730;
	bh=0YUfp2phG6HcP0iJ+6UNVhOyyyy+hzki/Z6aq03htYM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SvSTmOCOmzq+8qa2EBEjTti26MRNtO/LBQuIbnG9Dcd/RCm6xBCHf1gNz27e0RhrL
	 4cEfQgiSRe1BSGkaekVabttnlrLElQhIxTSRUXG3vjiiwmadyvGKqFjXitVtyyJA6J
	 P2A8085rxkN7Xb32IrxCLuxzlw/dUr1xNwu/l2hexX9IlMAjni338cdn5s6FWAbnKd
	 PkEUXQajtdzns9XpDa2zvaBMGE1xPfDPi0L45tD3nqzN4pn3C1AotzoplRUkT3J/L7
	 MBlPR6XRUW+AS58e4ddbLmvpntvh+EfnDCNVjFi2Y2b+2ElQhWO4e+0vy4AcXybScn
	 bZXZ/aBD51k0Q==
From: Namhyung Kim <namhyung@kernel.org>
To: acme@kernel.org, irogers@google.com, 
 Lalit Maganti <lalitmaganti@gmail.com>
Cc: adrian.hunter@intel.com, james.clark@linaro.org, jolsa@kernel.org, 
 mark.rutland@arm.com, alexander.shishkin@linux.intel.com, 
 peterz@infradead.org, mingo@redhat.com, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, leo.yan@arm.com
In-Reply-To: <20261115003507.1872482-1-lalitmaganti@gmail.com>
References: <20261115003507.1872482-1-lalitmaganti@gmail.com>
Subject: Re: [PATCH] perf tools: Stop using the deprecated
 argparse.FileType
Message-Id: <179599572802.1941110.16519236109018730843.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:08 -0800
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

On Sun, 15 Nov 2026 00:35:07 +0000, Lalit Maganti wrote:
> Python 3.14 deprecates argparse.FileType, and pylint 4 warns about each
> use of it. The perf build runs pylint and treats its warnings as errors,
> so the default build fails:
> 
>   pmu-events/jevents.py:1494:26: W4904: Using deprecated class FileType of module argparse (deprecated-class)
>   pmu-events/jevents.py:1496:33: W4904: Using deprecated class FileType of module argparse (deprecated-class)
>   tests/shell/lib/perf_json_output_lint.py:23:31: W4904: Using deprecated class FileType of module argparse (deprecated-class)
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


