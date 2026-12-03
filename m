Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325781;
	b=GvNuNVWOM5Vnybm9T3JD9Wlu+ven+wyGD6m1ysRZFPegq8bcV6P5hIMVNOPu+IoKQhur
	 DKGdZeqRGa9yeAEl5OOtD4z2bSN7brNK1QU75RQgtW4MQ54n8/6LOZYpr6/PMkbtC+4U/
	 80fOKX58Dm/0zR0uRTGwitICz0LfA7sT1obpYM/0lA7POuvyZSWehiPvZHKhAwjUF0esL
	 PKeZdfDCujrVq4EqyYdMKbYhwBe09UxTXjQGrbC4K6tOfSA2ldZVyCVIJ7CWrp77UMTZW
	 EqvXksmqlr5jfuCU/5b8+IsfrNxM6c2a9CB77IU/+qUL9XBrFbJRGaiCKMajpeIUzSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325781;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NdsUguSOoMv0mqUBtJcn23t6OwloRU/oHnuHIRPDjZA=;
	b=YLrnUqAyzOa3DzmXeimmwmzDK4Oh8zLd3IgeYAyPEtUcJbwg8alhoCC7p8U3yeqeJ3Lv
	 5Q4JkQlgT3a2eEvTT7oJ/oSCzvaddgCEzQ/W5QSw/gr8OZC9XYtfaOD3BZIjSc9Y7uK40
	 YceCEW9yBbpoDE8rOKWMmoYrNZwckSRVUzLwCJlHmk+pEe6kIImOZRy22qRrRLHZhMTjL
	 nHU7hNuUA3iuxfr96RXjWEBWGWliUPw6ed/sIE+qvwM8e/5Cp8jPlAckGjXNa3bqOSHQC
	 numnU5Ytwuw/3hOogV9s7x8LLLtQpzlMd6meO88uUf6yMt7OWM4d7Mi2/gbniMnIbNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWufvk9O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8CA606A335;
	Thu,  3 Dec 2026 19:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWufvk9O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BBD71F00933;
	Thu,  3 Dec 2026 19:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325780;
	bh=NdsUguSOoMv0mqUBtJcn23t6OwloRU/oHnuHIRPDjZA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nWufvk9OTZCd0k8CzLoa+e+TtXfZ27XdmxyK4wy6JrDW52eUJ2v53m0K1iFJ7vnXp
	 2XxbiULfEwXT9mLIOzjMP8JF+LJoVEad6PL2uMFIJ7JldHW8m4FzsgYlr7jEdscD2a
	 Xv1Y4B+paEl3Vt+v52gghCCMgaDAJV2BenyeOUKRrEjwr+5Y/bvNJInAMjkNbNVb88
	 3AvHbwmAbC9hOD8t3TWv5NtuAIjO8/ukyzqU/ClH6SwHXRjMUVSQC/m/ZV1GKl7OQX
	 DFDlLo5YnJmQVGwhR/QQbfY/d3eO2E6GgWnHLgTeGMh0ozTo8vtQ+XM06UivDmYeOQ
	 rBiMEuGcVURFQ==
Date: Thu, 3 Dec 2026 11:22:59 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Melo <arnaldo.melo@gmail.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Athira Rajeev <atrajeev@linux.ibm.com>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v13 00/19] perf coverage: A harness for perf, and the
 fixes it found
Message-ID: <axHBkx-zqTG3Vccu@google.com>
References: <20261125192312.34134-1-acme@kernel.org>
 <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com>
 <awxey0an0NZxalnu@phoenix2>
 <awyyY4BlXb8lOrWX@google.com>
 <E26EB089-ECC5-404F-99C7-47A6A60A781C@gmail.com>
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
In-Reply-To: <E26EB089-ECC5-404F-99C7-47A6A60A781C@gmail.com>

On Sun, Nov 29, 2026 at 09:45:00PM -0300, Arnaldo Melo wrote:
> On November 29, 2026 8:16:51 PM GMT-03:00, Namhyung Kim <namhyung@kernel.org> wrote:
> >Arnaldo, how do you want to process the series?  I'm not sure if they
> >are independent or not.
> 
> The two series are independent, but I think we should merge the tested one first, this series that Athira tested and provided his tested-by tag.
> 
> I hope the other one gets tested next, but IIRC there's some Sashiko comments I need to address that I'm waiting a while to respond to.
> 
> I have one more than depends on this coverage infrastructure that I'll submit after this one is merged.

I've applied the series except the patch 2 and 8 to perf-tools-next.
I'll check if the other series still applies cleanly.

Thanks,
Namhyung

