Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302944;
	b=IeVDI6wnWjmRmuwjn2pvHKI5Svt91wD/GgiFPPK/4EWY1fjlc0qYeCnI45D+uOVPV/jQ
	 ksIZqzRV0Kd8mq/SiQ6JOLVRVdQpFrwGO1pxXXDvmjsTioJ0pD0nOk2s/88VEI5qxKEg3
	 9iURIq2ItO04PvKoksLEfufMt1DGBE33fi3wuTupJSq1UVtB4KnPwT+pO84888t3oqHET
	 9xpLcrSqgGkexan1MTmR+1KjakD3sa2hEem8ybXJrwiqMRHAFpNfDPQReapgmjY3nG2Hy
	 KIP+LaIDqGMbPVMTuK8O/pIb92VY9dKr0Ss9Zb1iSZXSGx6foEEmoGJKy1bV/CI2xoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302944;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=nXHUnFkEra55ITgEfpenYxHT4bITuxafFfnSDjmVWFw=;
	b=bfoeRxg/WgNWCdqM8a1r6CDQXcLBK8X7vltWdkNQD6AaV2rRC5GbZAVtCllgC8JVxVC6
	 2i+L0bE3HyszfMpVKW2/XLxXbaSM9dLATZ9MV4WTruQ1lke1stxJWMygTYtFmfvi8rUWc
	 +tDecwcFRCdfHDjGPTlR004CobHywriI5cS/UrljDfRDk2myVlFbwnsf1Jrmc1FIsNFO8
	 wKVxqOp4/sy9hoG2eG+BXB4deagI0okWOeypsKX0wrYnncoBMDBmY6r9xoNhAneCs1YLY
	 MTBjqDyYAbqnoyTAPsXHWHozRw15uEbrf9R7exoPqENqT+As7+K+/2x6yfv6q1qm4gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VyWhhpb/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9410B606A33B;
	Tue, 15 Dec 2026 02:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyWhhpb/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9301F00936;
	Tue, 15 Dec 2026 02:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302944;
	bh=nXHUnFkEra55ITgEfpenYxHT4bITuxafFfnSDjmVWFw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VyWhhpb/DaBu5J14hHFFcvtx3250Fi2a/ci2PoINVAOfukzZ9oU7TovZNPj/Ap2Im
	 KWPX9Jx8DglL0w90HeJcgAbZ5LXdWrSAfu1LqFty/JabY3SKT5+RK4+zRF3TGDSIPp
	 HH9CT4qZtaXJV+yxsd6CAKWfhDnBlNmqi+tviowO7XPHW7SVOfbToaBpevon53SrY+
	 76VQHw7MLCy6Ddzd2GphDAMMcKNbKJzplIuYjT0Zh62PhSu7vidkCuCn6JmtBIEI1J
	 sPU/26nkpI+V6kCTqOGRS04goed8A+fgBcG5jl/AaTmt0FI3aSBxjxrWgRe++ZMXMy
	 Ou9rDTtCEFfPg==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, James Clark <james.clark@linaro.org>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org, 
 linux-perf-users@vger.kernel.org, 
 Arnaldo Carvalho de Melo <acme@redhat.com>, 
 Thomas Gleixner <tglx@kernel.org>
In-Reply-To: <20261210212206.41116-1-acme@kernel.org>
References: <20261210212206.41116-1-acme@kernel.org>
Subject: Re: [PATCH v1 1/1] perf doc: Only warn about missing man page
 tools when installing
Message-Id: <179730294366.615031.14706501072238611741.b4-ty@b4>
Date: Mon, 14 Dec 2026 18:49:03 -0800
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

On Thu, 10 Dec 2026 18:22:06 -0300, Arnaldo Carvalho de Melo wrote:
> try-install-man expands $(DO_INSTALL_MAN) in its prerequisite list, and
> the "Please install asciidoc xmlto" warning is that expansion, so every
> make that reads Documentation/Makefile prints it, 'make clean' included.
> Twice, since the included doc.dep makes make re-execute itself.
> 
> Move the warning to a recipe, so it's only printed when try-install-man
> is actually built.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


