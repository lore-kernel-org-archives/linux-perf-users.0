Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843606;
	b=ZF3jMVo3kxZFcMgwtuMZ2Gq7EjWoEwBcaf0Ef35QNAhxmts4R4Nuo0CmckP8EHCTI/MO
	 1qMwRuCgWuZHDWNnAbPDt7IQrWQGez3NBCCqmTNOmK9RbFMG33dp9ynAfaOHN/LEPjXkF
	 H+ypeP5k2/lWS1Buamy5qGjAj2ukesLlXqm78bYmcB7WI6vV/fyu6t/TgbfjY9km1T8Ry
	 f08B+XkiYkNEAOvpCDEhaa+HoKIJZ1ZdExc9Hs0dJGwkVWKGp0U4AtHXRawP7bNZgELkt
	 dtCZJik/krstr6h5p9GG9Y7Aa/V1+I/oPtl1HxwM/zAGYP/ECBs+JAOvTnu8OBiuCrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843606;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zQBR7WIqp8iVn7JCoWIWpXgIixknatah/kPKdsOcfCg=;
	b=XbF83HkLDAuT4S8GLOJnJpX2AGkLkVJKZ/1HFQ73+8E8x4eOx65EnrhEJXrNCe3FLtLh
	 HMEUQc2yUzJVnYYqbC5YlCqptgpOPxTJb5xSnGQn0dPZGuDnl2meHJYGaTaZkTVzQiD5S
	 ZEsZ1U/W52RLG2D5YgDDORuweKZRsmuT1M4NDDU1k8T25PvPbBU4xHGPU8ZV9r9/DNc3u
	 u39GOAqdgIcr5AyB/+855A75+i/xeoHPOwEZPArkPqFg/dmr6igOyCJRI44qMWMPkXV2d
	 kVLvKBu8kcGJVXEQ0vP1F0iWF6O6kJjaf5hXnKb9ziL7hYDj5I8uPECuryptgErFWGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+uAEcqO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B366606A31A;
	Wed,  9 Dec 2026 19:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+uAEcqO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E971F0092B;
	Wed,  9 Dec 2026 19:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843606;
	bh=zQBR7WIqp8iVn7JCoWIWpXgIixknatah/kPKdsOcfCg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F+uAEcqOOhiJ0bFAY/15+STfovqPbdoLaU41rRqdsXpqrsXyjoN6rvILIOfB+EGtm
	 sfs8TUKSYALGJq63MU1+7NJayVAsJvgfNSRth6XRuWrNOG/QWNqUC47i2fc8nmOPc+
	 m5SCK9FC+Fhkf3/dnHff/u32g0UA9P374tDoGzdbrzXfWUY9XLnI7YZCqmIy+JGCNM
	 d2T7Ck5ss4iMXk3dpOmm6utwr74c5dh+chg1WbSeHfutmydTTJ3Kv6C7tMDkZue3u2
	 yNpcp1kea+fUKwRPcnthlMM8X6a1NgF93MvB3fZ6nmHt/5xt12V+tQxXkZY6LbuDLu
	 ZjCVK+9+e6SKQ==
Date: Wed, 9 Dec 2026 16:13:23 -0300
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v5 4/4] perf annotate-data: Cache the per-instruction
 data type resolution
Message-ID: <axmoUwZFmKyA0OX4@phoenix2>
References: <20261208042054.31225-1-acme@kernel.org>
 <20261208042054.31225-5-acme@kernel.org>
 <axewbbaLf-4FC4lr@google.com>
 <axmMfUUIcYE1zwgE@phoenix2>
 <axmjWJhIdYxExaUy@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axmjWJhIdYxExaUy@google.com>

On Wed, Dec 09, 2026 at 10:52:08AM -0800, Namhyung Kim wrote:
> On Wed, Dec 09, 2026 at 02:14:37PM -0300, Arnaldo Carvalho de Melo wrote:
> > On Mon, Dec 07, 2026 at 11:23:25PM -0800, Namhyung Kim wrote:
> > > I'm curious where this speedup comes from.  What is per-CPU data type
> > > report exactly?  I thought (dso, ip) is checked only once, so I didn't
> > > add a cache for the results.  But if you have multiple events and they
> > > have samples in the same location, then it'd hit.
 
> > Right, that is one of the cases, but then there is skid, there are cases
> > that end up not generating a hist_entry and then the negative result
> > keeps being performed over and over, I updated the series with an extra
> > patch that adds a debug mode to show the cache misses and hits to help
> > explain the work the cache saves from being performed more than once,
> > and here is a more detailed AI assisted response from a lot of back and
> > forth with me (I wouldn't be so patient to test that many possibilities
> > by hand, so yeah, thanks AI for helping me with that), that maybe helps:
 
> > The per-CPU data type report is `perf report --sort cpu,type`, that is
> > where the 20.0s -> 7.2s comes from.
 
> Ah, right.  Having 'cpu' in the sort key will repeat the processing for
> the same instruction.  Same for the other sort keys that can split the
> DSO into different samples.
 
> Yeah, then it makes sense to have a cache for the type result.  It'd be
> good to support more sort keys efficiently.

And then this comes originally from my work on integrating perf with
pahole, where pahole (or other tools) expect a per-sample resolution of
types (a CTF output with all samples having the type resolved, when
possible), no hist_entry involved, so the "cache" effect a hist_entry
has (to some degree, as we saw in this series), is not there at all and
we really need a real cache to avoid repeating the type resolution at
each sample.

- Arnaldo
