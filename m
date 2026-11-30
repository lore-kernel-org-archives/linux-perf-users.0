Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074086;
	b=rNLAPTyu/GKfQdhhHci5YOcJRJxCU5+QAI5w4Uh0cRzLpy83rG6U5y+4w/+Efg1Kl0kV
	 TjIxSOeT5asFBSt1pJI1SpcigqnA3Rjk+JhHZ9svySK13ov64TMZM49YapvIcwzj4dfd2
	 KQaS7D2NffjB20BzVMwTpEOh8Ax8yLkuIUvGyzMO253Cqhr0AwpQBuGaCocJyaN+XjX4x
	 TpJ/x5L5+UnvFVWakDDqt2cTB2FP/6Q+7bTlMNcqOQwGdemyBgfoe038OiUO8csInglNy
	 IODIKq1us1csPloTEcGnXkJnWg2iG9vUMdQtbkjYYskYnj+X1dnTvxRxTJAY6DsFXoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074086;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=BK08tdWRY9UY6oulfZggymqVbb38LNL76AQwwec1/o8=;
	b=FqK1CRDMviJvhvcBQKF7xcLvgQSJpMeUnTHRnG6viuG/mS2efZ8xdQTbJVXZ5t8Im5Ue
	 DIMoHNvGtZE8kD7CgyfnETjWLQyg58XPvq1Xo0J9GhTYwNNceLU45Rxx9BJwSLDGAWjxw
	 wsrvzUBi0RtkIaa/YaVeZR33WjNeTWgc5Q92QZtwqMSshxW8GOeULtFL7o97lRTWpkEY6
	 ED88vTVDwQ+P8qVJ58/kTkG4vU0lrkn9sEIX3E/0o+qY3ljOA6bgEC8EIRmlFzU0u1ODi
	 aGzpBa4KirduMuW7GJUvYZxd2TW4OAY5svSMX74uIkt9LlDIBn3f8mIEvdjEQLqSn4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VteRWOhv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7774E606A31A;
	Mon, 30 Nov 2026 21:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VteRWOhv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 831011F000C1;
	Mon, 30 Nov 2026 21:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074086;
	bh=BK08tdWRY9UY6oulfZggymqVbb38LNL76AQwwec1/o8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VteRWOhvOTeKtPRwh69DEuf8tffUw1VEOYF0r66oGlKBsyL5u63EhJZGHCIE7WMnu
	 45yWb9g0GooRRgP2412WdZJcnI3SviUcze5y2jWPxF6xtGKlkeexPz8rbmWV7Dxa94
	 uHc2vMxgYJfUDJIhNm1RQ2toXRVUw1lAY4W3GQ1F0bLgIg/BLoL8jMd4KKR3xYsSKm
	 wnxxyboQ3iq+guGtREPqHY3N/psOLIa6Ra4849/brV3YVlQ/koPHlS7RfueAiBKgCD
	 Pu49huLd4b+Rp8CxY5F5yJiSIeFg5pO6oKDr4l6gcFst01K0D9TiSIgCbRk+Hqjxkh
	 G55bbE50jzwWg==
Date: Mon, 30 Nov 2026 18:28:02 -0300
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Athira Rajeev <atrajeev@linux.ibm.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v13 00/19] perf coverage: A harness for perf, and the
 fixes it found
Message-ID: <aw3qYofgRgW9Pezk@phoenix2>
References: <20261125192312.34134-1-acme@kernel.org>
 <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com>
 <awxey0an0NZxalnu@phoenix2>
 <89EB6A5F-10E5-4F7C-8932-3125063480D8@linux.ibm.com>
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
In-Reply-To: <89EB6A5F-10E5-4F7C-8932-3125063480D8@linux.ibm.com>

On Mon, Nov 30, 2026 at 06:34:28PM +0530, Athira Rajeev wrote:
> > On 29 Nov 2026, at 10:50 PM, Arnaldo Carvalho de Melo <acme@kernel.org> wrote:
> > On Sun, Nov 29, 2026 at 04:32:33PM +0530, Athira Rajeev wrote:
> >> Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>
 
> > Thanks a lot!

> > there's another series posted that add more perf test tests, new ones
> > and additions to existing ones eggs will most likely bump the code
> > that's tested/covered in ppc64.
 
> Sure Arnaldo, I am trying this series next "perf tests: Add coverage for the untested perf subcommands”, and will share the feedback soon

Thanks a lot for testing, really appreciated.

We need to have good coverage in these days where implementing new
features that end up changing existing infrastructure may instabilize
the codebase, better allow for experimentation by having a good safety
net in the form of regression tests and coverage analysis.

Working with this I found and fixed several patches, I'm trying to ease
review by having fixes first, tests and then some changes in
infrastructure that helps further testing.

Reviewing is hard, we need to facilitate it as much as we can, otherwise
things gets to a standstill and progress stalls.

I'm working now in more regression tests that are independent of these
two series that are, as well, independend of each other.

- Arnaldo
