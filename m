Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481163;
	b=Kcf/rlKGriaGrMPcbOUN2DFNaTWmjLtfotFdejHxOqlpKhopvODd4K7QxrsxKEv2nay/
	 7OkKF+CDUe69a01KHrrc+23Z7+og+YGJaGmzPego6TxXQ8NDpLFmrJdYaI9tx/2yuO4Ae
	 Cn2FWroQ/zvQxKyTTQjcwyEsl+ZYGuaD6tur4dUEwMqJgVMkT57pY5Z2PTnWpuApD/5+N
	 HK0V8mI7fqjcd96jK3lb2OkqmyeuvI4thDzQbfaASo6gx7A0+NwYStenNHkjIzJMSNfpl
	 BkI62aCgfE/b/YszZl5LTogXpV2Wg393PyfXd68Lw80AEogMdJzDoVnvaq3GZFXecaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=aFMrTu2Q7Lk+XhOnj4uEyVPBqkrO06u4guaonkwwIRo=;
	b=GeAIEiB0+xjEyue6dWxhXMZQfr1atewRpi8cgzw8eoKXIfJDXxDUGGgchwRObU0+yRjG
	 Mv62rkiMy4vBEY6bjRVoKSgO2ARmhnV4AZFu0hvjx5N3uExcpG+3RsjeWAcjmoixVGhN/
	 oD1yEL8s96MBd8gl3u+XqZM5aoGQbF12r5ezvcNs8ZhQa/3OIR/P0i6hS1ReBl6uBgePA
	 YdS5wQ6gkwhbnvc8QokvRKLf6Og28uLQZ3NGiKj8NpVqWNKorBzVdKJdg90gJIDnuhmDV
	 XrytrWD1RXINFWtDMfIew491lg3EY8M7UYtZ3P/Z1iUi5/bnE9vaJ+k1LjyGUt0xjMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHCxBrtP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DC9606A31D;
	Thu, 17 Dec 2026 04:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HHCxBrtP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E8E51F00936;
	Thu, 17 Dec 2026 04:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481163;
	bh=aFMrTu2Q7Lk+XhOnj4uEyVPBqkrO06u4guaonkwwIRo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HHCxBrtPu0cXlCEOYrL43371KZdJK172/ScWpGNARIIxknI6AnKft7M3zlXaszTmG
	 LJnwc8pvtGtahXTcR7uk84H5YekfBw5ZGiHOpN9YdlezQCgTFoLEHu4EGhqb0+zzBD
	 0ZeETS5ilXdhLkQxJFKQ+ik4eMI5dRR+Nc0iLYb/MsB9vRNIaZvAhDj7RBe2kYT9cT
	 OsJ5zNz2OtSwL84PFw9alwfdQ7FEenT9/KG3Cjik5Ot6l5NyM4MzEWLCDQPY4sUi2w
	 rvVMFm8n++VkuL5J/S7nBlk30omKY+OQu3yt9NvYn9rRb993rxoqO8FwRdQKyn5uB4
	 t3tnucKZwJ8aQ==
Date: Wed, 16 Dec 2026 20:19:21 -0800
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
Subject: Re: [PATCH v7 11/29] perf dso: Track DSO data status per binary type
 using bitmasks
Message-ID: <ayNiyexqTcOJ-J3l@google.com>
References: <20261216210357.1287996-1-namhyung@kernel.org>
 <20261216210357.1287996-12-namhyung@kernel.org>
 <CAP-5=fWCyJ8biyKr9ss3z28mTfZrNMc_AKz4=ECb-M9XQ0-yJA@mail.gmail.com>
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
In-Reply-To: <CAP-5=fWCyJ8biyKr9ss3z28mTfZrNMc_AKz4=ECb-M9XQ0-yJA@mail.gmail.com>

On Wed, Dec 16, 2026 at 06:59:46PM -0800, Ian Rogers wrote:
> On Wed, Dec 16, 2026 at 1:04 PM Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Currently struct dso_data stores a single int status field across the
> > DSO.  When tracking open/error status independently per enum
> > dso_binary_type, a single field can conflate failures on one binary type
> > (e.g., runtime binary) with another (e.g., debuginfo or symtab).
> >
> > Replace dso_data->status with u32 status_ok and status_error bitmasks
> > indexed by enum dso_binary_type, updated with __ATOMIC_RELAXED atomic
> > bit operations in dso_data__set_status() and read locklessly in
> > dso__data_status().  Remove the redundant upfront status checks in
> > dso__data_read_offset() and dso__data_write_cache_offs(), checking
> > per-type status inside data_read_write_offset() and dso__data_get_fd()
> > after resolving the binary type instead.
> >
> > Signed-off-by: Namhyung Kim <namhyung@kernel.org>
> > ---
> >  tools/perf/util/dso.c | 90 +++++++++++++++++++++++++++++--------------
> >  tools/perf/util/dso.h |  3 +-
> >  2 files changed, 64 insertions(+), 29 deletions(-)
> >
> > diff --git a/tools/perf/util/dso.c b/tools/perf/util/dso.c
> > index 47a8182ce26268fa..749eebfb09943d69 100644
> > --- a/tools/perf/util/dso.c
> > +++ b/tools/perf/util/dso.c
> > @@ -1000,6 +1000,36 @@ enum dso_binary_type dso__find_binary_type(struct dso *dso)
> >         return ret;
> >  }
> >
> > +static void dso_data__set_status(struct dso *dso, enum dso_binary_type type,
> > +                                enum dso_data_status status)
> > +{
> > +       u32 bit;
> > +
> > +       _Static_assert(DSO_BINARY_TYPE__NOT_FOUND < 32,
> > +                      "DSO binary types must fit in 32-bit status masks");
> > +
> > +       if ((unsigned int)type >= 32)
> > +               return;
> > +
> > +       bit = 1U << type;
> > +       if (status == DSO_DATA_STATUS_ERROR) {
> > +               __atomic_fetch_or(&dso__data(dso)->status_error, bit,
> > +                                 __ATOMIC_RELAXED);
> 
> Rather than the compiler reserved versions of atomics can we use stdatomic.h?

Sure, I'll update.

Thanks,
Namhyung

