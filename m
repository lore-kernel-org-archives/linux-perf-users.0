Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995734;
	b=EPgKPRhfU/0xdJ2uip9K04reyEah3aYjGiE/1MtqXRrrwtuWEICTwdQeVK6jw8Q6Juz2
	 5cIf/OFqBo0PCYwkSHv6RuQtGJS5VpVQWomSfI7z7rwT9uhM47tO9VNccLYQWE5cd+oAG
	 kUwPz+j7EyNDgrs+6YMA1I2mH7dMPrYL9m+I+hnSYtHaYmpoaQWe6W+YZfyzhU9yHmWmb
	 eBHwkz3pDYaWRQmeZ74K5fePbXflASWUO7K++0SESvKKSwWphZz4zB1M+Do0q/vaKW7h3
	 BPbG/1RI0l3lLag1+mzde6+c7tnOyzF0rGLLxRJFZQVwz3IJGbSroRR7mtv2go1McMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995734;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Vejb6j+nmc8LKXM+cDS8rO67sUb7oyVAVoyOD9pYdF8=;
	b=U7gmpS0J+d/DmSKb1QRJi/0Krte+/vbGIdn2casYu6+U9FLvYyUPbC7sN+ouGx1CapEN
	 kOuRJBN6waSkRcU8wlXbupzP0uuVAON1QzRFd84N65lHWlX8sDRqvlDEYaT/yBwIzIVIz
	 zvMvLmfy548hhnyi+TzP9c0vFZSAZjEVbiHWZ1XCImn4BPdB5LP9MV6b/z0dtV8jXSE7J
	 rhs5P9D8uKmGVQZhdyJaHVvbWrbYOB6JjMCJJ4pWzSPavi/7gWPC3a3tmYNwJPKg12oh5
	 Jkgpw9H7gEssx0wXbnaE+I3ooYSLNl4lkeMgG4FL9Ybk49Q1B84seDXoIg9xrVm9byA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfEcljVz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D18606A690;
	Sun, 29 Nov 2026 23:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RfEcljVz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEB751F00923;
	Sun, 29 Nov 2026 23:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795995733;
	bh=Vejb6j+nmc8LKXM+cDS8rO67sUb7oyVAVoyOD9pYdF8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RfEcljVzO989JyHHW5C0/4hFbaOfBiUnrf+r1kqSAQYSfu2Rc9GSyVz7VAeK9WJoP
	 k+bBTGxliC+ci9q9WJ6oyaJlTfwnjviPSKo3yG15r1ZmSWKeJOVkIRHvmn0bzx6xeO
	 nAhSoPmhzG9vVrvPyK8cLnzCdB5Tbl8AWLmINUjlWWQa0uyqPiVMnzayg3aQiUU+Td
	 6skud32yygEOhOr2z8bJEPTnIVv8JkO/ujslu8dCjzn1PHIgIB2hz7rXSeP23crthA
	 stcWJncDmsXezZZE+9KJccVx/KGbK6l905b/v3WENxOgpw7Atx/3QgHekYTOy7DeQp
	 zsRijgIC+pPlA==
From: Namhyung Kim <namhyung@kernel.org>
To: linux-perf-users@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
 Peter Zijlstra <peterz@infradead.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>, 
 John Garry <john.garry@linux.dev>, linux-arm-kernel@lists.infradead.org, 
 Ilkka Koskinen <ilkka@os.amperecomputing.com>, linux-kernel@vger.kernel.org, 
 Will Deacon <will@kernel.org>, Mike Leach <mike.leach@arm.com>, 
 Leo Yan <leo.yan@linux.dev>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>
In-Reply-To: <20261125040016.1675748-1-takano32@gmail.com>
References: <20261125040016.1675748-1-takano32@gmail.com>
Subject: Re: [PATCH v13 0/2] perf jevents: Reject unknown keys in the JSON
 tables
Message-Id: <179599573043.1941110.787110981217565157.b4-ty@b4>
Date: Sun, 29 Nov 2026 15:42:10 -0800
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

On Wed, 25 Nov 2026 04:00:14 +0000, TAKANO Mitsuhiro wrote:
> Rebased onto perf-tools-next, as Namhyung asked.  This is v13.
> 
> The rebase drops the AMD hunks from 1/2: they are already in
> perf-tools-next as commit edd09316bd37 ("perf vendor events amd: Fix a
> misspelled JSON key").  So 1/2 now touches only the arm64 file, and its
> message no longer claims to carry the AMD half.  1/2 now fixes the 16
> AmpereOneX entries that spell PublicDescription as "PublicDescrition";
> Ilkka has acked the patch, which is not yet in perf-tools-next.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


