Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491904;
	b=CoFXWO3SXE+SD/uebcOTG1TOjdk+LwsoNBSjIyWMIEkXoaA9bxzbYrsUp2AfGecj15gM
	 5FP/+clcWjRtHJYYtw4Mubx1xJ8PElqTjbS46rhllk6c0kgoWAyCzd5q8mBcXWLnJh58g
	 tOYyZbNO2ZUeOXw5dHnCv4hd4zNS6z+uKuc8z82tseuhl2a1hsf3eeMoUQbc8Rsf7QIMm
	 TkW3teaeOE9Uh5DAcCsYExN6/w1Eb2ktBR0sbhwsjhfsBDXYS0uNFERAiT+nLzMIW7PN0
	 ODA7eTokdHDK9uKEZm21XZp2egcTzKJbnwgJapcFTa5hrFqixBEP3/gffAVIZyllGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491904;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=llsC+E6e42UAyecFSZV+kvCjFfRUS1DrdR0dpWwq4mY=;
	b=IPOkT3JX1RWjEMx3AanXEKWdiXAsfY8IWWKIQ0/xyfbVjRSQUQ2zKj1YjDnxo+Xykol0
	 onw6P4PB0sdUU1yuDWQwfLz1j8z3lIEtNWJMoHF3YUOpzUQfPjGjwyolBu/1QizCqurS1
	 gzeIOu403N+96unTlHWDenXZaFDfNEt87whpFi/ImD7Nms+DGIEhicO81sYE417H3Yzcb
	 WhAajoBhgOusVZkQc2CML3lWNKtETw4w0CTRc3Em54CtmCGYL8LGmtxCrhqFVkQ+KKkZF
	 Ko/rJXDGtxvTNOa2cyN1W/wn14Kiwl7xW6/f+vtRrzr0E4UA3ANQO+C3e41ayCId3kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiGkKWuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6611E606A31D;
	Thu, 17 Dec 2026 07:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiGkKWuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0CF91F00936;
	Thu, 17 Dec 2026 07:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491904;
	bh=llsC+E6e42UAyecFSZV+kvCjFfRUS1DrdR0dpWwq4mY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NiGkKWuMPLcf0xy7KPvW/wxf0QQ1JbZhH93NPwnqCHt/BAgA8aZB2XpiWyT6QswU6
	 lHSdYMtQM+QpaNH3Tnir/n0MzdaTIXmv5mLxgW150gpfk/qKmuBnp5/d3OfQHhAp7j
	 ta71ap6kV32UhB4COSRpndGct0hnvdR2sIzsPWla7sYUAmEMaEq73RbIF1iOpoHrtz
	 W2qZW3MvI3EZVP4sMx99sfrqdnoJb5VoS/4BjSrDcL4VEK0oG4SnZDyYLU413RvcUV
	 YZcQOWxmgUdPan5NGPcsnG9O/Fsrs2TwLfzZ6gzgcWgcjktJ5jAvWws+oW9aYep426
	 wNiBTeu+MSZPA==
Date: Wed, 16 Dec 2026 23:18:22 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org,
	Alireza Haghdoost <haghdoost@uber.com>
Subject: Re: [PATCH v7 22/29] perf dso: Do not mark permanent error on EMFILE
Message-ID: <ayOMvj5KTEqkkyf5@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-23-namhyung@kernel.org>
 <CAP-5=fUBDLnYO8-oJ5oGhaAHPmsqo6eVWy1QekX=k=JtLz565g@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAP-5=fUBDLnYO8-oJ5oGhaAHPmsqo6eVWy1QekX=k=JtLz565g@mail.gmail.com>

On Wed, Dec 16, 2026 at 07:52:26PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Clear errno before dso__get_filename() in __open_dso(), return -err from
> > do_open(), and avoid immediately setting DSO_DATA_STATUS_ERROR when
> > open_dso() fails with -EMFILE, so transient file descriptor exhaustion
> > does not permanently prevent reopening the DSO data file later.
> >
> > Bound consecutive -EMFILE retries per entry via emfile_retries
> > (DSO_DATA_EMFILE_MAX_RETRIES) before falling back to
> > DSO_DATA_STATUS_ERROR, preventing unbounded retries in hot paths if
> > file descriptor exhaustion persists outside DSO data caching.
> 
> Scenarios like EMFILE are where the shrinking changes would be nice.
> We catch EMFILE, call shrink as a result, and retry after hopefully
> DSOs, ELF code, etc., were unloaded. I think it is okay to take this
> series first, but we should remember to add the shrinking calls for
> EMFILE.

Well.. with EMFILE, it only closes file descriptors but does not release
the cache memory.

Thanks,
Namhyung

