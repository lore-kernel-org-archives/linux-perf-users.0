Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157093;
	b=cUFqTnd3TIoqbK3gkD6F8c9g3VsXcEtins4haRWlMKMIvW1q69HrrshzHEoATRd+yGzx
	 LrGC+paGgxgCkRI1NperLqRjBrI34Di35AStl47eFqtYosztcBlgXJb+AJcAufO80NtdX
	 Ih6ZC/5NjrZnom+39SCQXAK03x+1TPO8HIdwkNnWLl8gWXgC6BS4ER75TiMeYn0cfnKEu
	 mtXclO8lp6jvO+3ChYl9JpH+mN2KMiQ3EOHBHncKmO4vBLQVFN7zoZCmLl27kgvB1M94p
	 yWSw2mtxUrg6zrVBpy6rRZp4PhMaQu5hgSc7bNeOnInKreq6Pfhd8Bi75HCUcPS6bJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157093;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fV9gSzwZcKaFVdA3c0e94V2nBc2gxx4Kml5tD8Td3Eo=;
	b=iLneIkyyhRzH6epNnZY01NGQbRe8jTjEsHdQXuXhNbvqy3WhZuD3EZrKFMowJoLUeKpq
	 32oHn9UWlQcJUVa45dOZiHsi0KpMZu2xgGPxg9sWs6KJnLFBMj+JYHnXOja4hJqY91pFM
	 93BQT/wk11NRETMhlX8hE9FOvdZ9yN9kNaLkvIVtPhF62GDGhjgzOVTW9qaAwKXLWI7CG
	 NG8r1/sQtrwP5Yq9eO5uUS+zICV8HTGQqKdevMZkS77ELXKaACgf9ekQ4RIkb+0l3OaLp
	 XeUPrflAlDCxJL08JvriEES3mXFawJfeHeaTrvI5mgFwmrDo+nhJZSKxEWlvVni5Hnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHNlz9zF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25D8606A31A;
	Tue,  1 Dec 2026 20:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHNlz9zF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE851F00899;
	Tue,  1 Dec 2026 20:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157093;
	bh=fV9gSzwZcKaFVdA3c0e94V2nBc2gxx4Kml5tD8Td3Eo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AHNlz9zFbsjHy8m80L5DsD1ELRl/yI9Bjowxv2VJEmaTW53Rbk56PPJJcQCiM3A3Y
	 YnhL74lFiBils+R+AG1NWC/pSfUtc5tQehnJta8MXJkgWr09vdfMk2lpBbf+9G8tP5
	 2CS/eZ8xQwqaDG/STrGRQb4UqZqtHgxKWFa1PP6DPdFY52MhAX3oZxKyw0euoLzEXH
	 yAqZkGBto9mCAygNmUsngEuaZSjB4vdfMDoBGiWDvKEYjLSVodMlYCGyyqSZkY6NP+
	 /t5+H3bHwWhDEGcyaJbh50b/TeiduJ4XIIVzsZ+jXk+iRuV0aDb/8L4bRr3QVC84nB
	 8LcPCHQtyW98A==
Date: Tue, 1 Dec 2026 13:31:26 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Nicolas Schier <nsc@kernel.org>, linux-kbuild@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/7] kbuild: build the userspace tools in tools/ with
 the kernel
Message-ID: <20261201203126.GA3615491@ax162>
References: <20261112195427.3411746-1-sashal@kernel.org>
 <20261116182426.3440056-1-sashal@kernel.org>
 <20261116193513.GA1037705@ax162>
 <20261201023512.GA2264386@ax162>
 <20261201175052.733351-1-sashal@kernel.org>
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
In-Reply-To: <20261201175052.733351-1-sashal@kernel.org>

On Tue, Dec 01, 2026 at 12:50:52PM -0500, Sasha Levin wrote:
> One question while you're here: param_test.c marks loop_cnt_1..6 as
> "used" and only reads them from inline asm on x86, and clang 23 still
> says "set but not used". Is that intended? "used" does silence
> -Wunused-variable.

I doubt that is intended. I submitted a fix for this on the LLVM side,
we will see what they say:

  https://github.com/llvm/llvm-project/pull/247775

-- 
Cheers,
Nathan
