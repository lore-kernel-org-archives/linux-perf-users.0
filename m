Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055701;
	b=I1u5Nv5VQXpKIOyL0Va5qcP6vI2fRe/rVeqUaO8a5GJqZ1K0VK7JxaYMzk4qNxGlA/Iu
	 WVNbHV5cAG02pkY4861PenpPKTqS3Z/0ONMyGECSp96mj5x5dEQQ1Hle8m/yoG90QUC+w
	 XKHerFJcVSX4yAoaN5Zzxxs3kDSS8Gjo3/TtKu272uY/2cEPORmV4QCRen4a6QbbzkrWv
	 gaC3wqyFcPacY9HayzKbedOL8fA0/Z2CFGrUyCocqhr47HIV/vtSx8NwGycraq+M68A+P
	 xtcdNnOj+a5JNqfzZ+xkeYT38zxLQZHScXTsZXQoLGB0l5uueJ+nV3EjnHcjB3X/X4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055701;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wb9YLsFyArVHm4sYVm9kgJBdiZAx9m1XbPieDaAqYrI=;
	b=FhgxV7xj+7w2uycmwhutNZunhVCToHtUA2o49eq4pV/E8HPwCzhCbJ8KkkXHrdKNPHY6
	 pwcsGcIwfPPOrha9jiPOyhe9k7RW0pEL8aDvvRU3ajLGY6ozXKPh93beTqKrFTsEqNbmH
	 GbOShRcWbLh2M2keMxfPBxcyDNJkuArjCkEdWS/P6aTH8Q6yXYMMxTWPEhz1qCMQBD4Md
	 LhoAIGeZIfZK93dW1Pcj7DegN3XTrcw5b39fjeuuvh5Xqytg9GYraIcmGLiFWEEDRHGNC
	 QiOj97c8DCuR0HNA8S0oZlXBh6qMAi/L6bWG5EAvWglxwHDAXpmvpVpFAT7Pz+2w3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRw4LOlw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C17606A31A;
	Wed, 23 Dec 2026 19:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRw4LOlw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A0F1F000D9;
	Wed, 23 Dec 2026 19:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055700;
	bh=wb9YLsFyArVHm4sYVm9kgJBdiZAx9m1XbPieDaAqYrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jRw4LOlw2yQSousse5VWcN7JaRoQ02KG5A1Bz/B4aekm79mLDlKawP7MVazan8n9V
	 z+jROk9JcixKPfGHOxFvJvvC0XgiuTFwQnmPTV52z9dZC7E3lpN/xYzN0gJrvoYgP4
	 VvzAvN72U0ZpbUiuBews6Jjn6U4xnyPLYBBHYkDlozMvf54t6yp0Wtd73FnWr+GHTV
	 RAEsCsK4+fE10wu1f2f8SYF0Wou4d3GPg12K/0NF/CPut/ts9nC+VTVXEpZdOWPxxv
	 vxkSzI10Flp/mLqzfFmY5knvr0cGsoBL39p5VKmsnn8+cbzgr6Sa7k3m+JuiMwavTX
	 qhKzi2tS9QoCQ==
Date: Wed, 23 Dec 2026 11:54:59 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>,
	James Clark <james.clark@linaro.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>,
	linux-perf-users@vger.kernel.org
Subject: Re: [GIT PULL] perf-tools update for v7.5
Message-ID: <aywnE1AUCaigIbtB@google.com>
References: <20261221232859.188683-1-namhyung@kernel.org>
 <CAHk-=wiYTsM+R4rL7j3YN1XXWsJUwMdFYVs+ca-E73g00nhh=Q@mail.gmail.com>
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
In-Reply-To: <CAHk-=wiYTsM+R4rL7j3YN1XXWsJUwMdFYVs+ca-E73g00nhh=Q@mail.gmail.com>

Hi Linus,

On Wed, Dec 23, 2026 at 10:16:09AM -0800, Linus Torvalds wrote:
> On Mon, 21 Dec 2026 at 15:29, Namhyung Kim <namhyung@kernel.org> wrote:
> >
> > Please consider pulling the following changes in perf tools for v7.5.
> 
> So as pr-tracker-bot already notified you, I've pulled and pushed out.

Thanks!

> 
> But only after pushing out did I notice that this causes a ton of
> untracked json files:
> 
> Untracked files:
>   (use "git add <file>..." to include in what will be committed)
>   tools/perf/pmu-events/arch/common/common/legacy-cache.json
>   tools/perf/pmu-events/arch/x86/alderlake/extra-metricgroups.json
>   tools/perf/pmu-events/arch/x86/alderlake/extra-metrics.json
>   tools/perf/pmu-events/arch/x86/alderlaken/extra-metricgroups.json
>   tools/perf/pmu-events/arch/x86/alderlaken/extra-metrics.json
>   ...
> 
> That may actually have been pre-existing and I may just not have
> re-built 'perf' in a while.
> 
> So it might not be new, but there's definitely a .gitignore that wants
> some tender loving care.

Oh, right.  The change removed the .gitignore rule (and make clean) for
the existing files.  But it seems we need to keep the rule.   I'll send
a fix soon.

Thanks,
Namhyung

