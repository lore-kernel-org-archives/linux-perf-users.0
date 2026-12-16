Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442732;
	b=dwjqlz4mqKvRtvFrmccEHGMYJ1oSs3aO+Cb6QeFxZa5VOK9jgJV5YYjO7Dgq5Zp0fVsk
	 Ule7rXP0qoatxjxbi9nqkjp7wPqpOWS4YpwVU8LF2GLobkFX3S3EZVeaJH4bJnGp5Fcvt
	 HkBijrFbbirz1IXDnVEwF8m1ZrNx+Hs2fPNN8egD3YmczuqdsLaLAfz/m0GPQqWoRSFor
	 uj839Hoq2FcoMTGArPn/DTd52LmFI+yenDx44SdHxmvTLqO210JSZTCCOTG71MVlClekN
	 uy/oOCj+vAvf86rjHo2UaJidJualRQfHB7QqV8aaQ/FlCxz6a+tZileZFZWKAPzYvEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442732;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=moeSCuAIE0UKU6kL1AEV6BoQnYGKIYg5LbKp5QMPQtU=;
	b=dTDdzAgdZ3ZPx/l1V5NtnzKBSYLruPT/h+l0t9FpN0ywhsvPNj7ENKEeH3bNDNlGbaDw
	 jHcz/U0Y3h8JVkavHrIL4eis29EaB+FN4XpGHNXqK+nyJQ1h8Ti5m9VIyqdW6zQTpK4Xk
	 Yl1Ibgoiq5ch+gVOLYPDeicwuMm09aTzWs4qhav39DmUF12WxvT+WNIDCJCHcjdm1qKYl
	 +CDwScOY5k5Phy+tBzQzwt9xjOVAlq5/U6epBscXadaHN7JkZLo5UjEwNEM6Xg1yuRRhC
	 li1evlwbfawiUUCNqyQpcXM+WyNaedIpYQrgYNt+/BLQbLWhypdKwsJiQSnq+OXxxPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvhCF2Wy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EED606A31D;
	Wed, 16 Dec 2026 17:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PvhCF2Wy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9AD1F00936;
	Wed, 16 Dec 2026 17:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442731;
	bh=moeSCuAIE0UKU6kL1AEV6BoQnYGKIYg5LbKp5QMPQtU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PvhCF2Wyci9aaETDpGBjOQm+2+b0cRe9oiwbc6Ran4NYLVDuDPEjcj7FALhHdzo82
	 YV8OZLkdmeK+hfSVun1iGwWG5IeJxHFs5CMBAq7BXVLBCDXSCouQEN+ButCePgeREm
	 R5RFS3BGm4lyo4bEoPGb49NuULxAwxA33dWnEi+ch4yj0/0nWsR/n+fqtVC+t8emAJ
	 oojdXWALW5bYt/iexuQdTuDrex5KwoK7ZBZya0KLCm5zSjAkjm3dqPhWJzgCmM0NBE
	 vB98NS+hKpCl3Jmni3esnJ/7d82WToCX4+AZDLTbhs3RkSsGRnF1F2JD+T/e3gjxBH
	 g7dA4W3WQ6rsg==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
 linux-perf-users@vger.kernel.org, Tabby <nyanpasu256@gmail.com>
In-Reply-To: <20261215081447.722328-1-namhyung@kernel.org>
References: <20261215081447.722328-1-namhyung@kernel.org>
Subject: Re: [PATCH v2] perf script: Keep exited threads for off-cpu events
Message-Id: <179744273131.1161411.11262235702685939657.b4-ty@b4>
Date: Wed, 16 Dec 2026 09:38:51 -0800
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

On Tue, 15 Dec 2026 00:14:47 -0800, Namhyung Kim wrote:
> Off-cpu events collected in BPF maps are synthesized at the end of the
> session with a dummy timestamp (OFF_CPU_TIMESTAMP) after target tasks
> have already exited.  But perf script doesn't set symbol_conf.keep_
> exited_threads to true.  As a result, exited threads and their memory
> maps are removed before the at-the-end off-cpu samples are processed,
> causing perf script to print [unknown] for all stack frames.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


