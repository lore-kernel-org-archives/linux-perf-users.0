Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064189;
	b=qtZQW2fzzPTh/ZsYlio0Hwy2tQRS5NVld+S/t6jc6FDLhmhuyJl/ETblxlcovEMqHJA7
	 ZpN73eVcd5BU0AsDLIzjMvhLDI+xyTrcX0VhGzZDBg4BLGw+P2pTyAay5xX0UxJ0Y/xpd
	 R4RI2WuoCLzjwbLZwzk/gf9cg1pPlJU1V6F5AdFO9IHgUfVU9WUq8SphZB3NnFqCVPRuq
	 wW763I+mAPr444o1QprTrvrRyy0PjiHXOlzLDrfTvyHz9ozIxEetLfZAmGrUQkL8yc/fD
	 0+90mBNBfrv3/iPRerAh071DiBvzFc8SDzi+xaF0QIrKj3j4y9kj7vZITsw6Jf2nSrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tGswOtodanwel2IDBIAfqg5vEy4MYkqoElkDuX/jHEQ=;
	b=flPplfgRnrG592/C7piuVA0Cru1xgnG5Ry95y6DMSV+yU9TIvbpkyzO187Gb9DHZ2kri
	 Tu5o+YXF/zf+a9RjHX9hZEE2Vt5ofG2JBUCiPSxJeBfyS2swduhr1YyIznLOJsnHk5ij+
	 4Y4iOq2Ribkbq4AGCLpz6lz/i45UyjEeLMF8TtC5qCxleoBG5P7spWrAxsBnLkgUNhRKf
	 BcbHBzZaU0FZIb8PlRl1sgAwdAE8O25P+LsI9lyJsi1J26zdlcmpuIEnsZR0TMfOWQJ0X
	 7ByR/PqauMFlS7fF7Rz19YyZRxHAtA1LLJGEDAjbODUyWH0TMY2Nl/CmqJpv1LjxABw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pu3PqnPD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14ECF606A325
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 18:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14ECF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pu3PqnPD
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-54492d8a988so2640231cf.0
        for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 10:43:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064188; cv=none;
        d=google.com; s=arc-20260327;
        b=sgWlsRvjY3+fRcDFxON2tBfV980NtEnUje4FKJbv00abkJlxU2BJIq1dlflwTRlryr
         YQEveZVvIJtJumcSMKh6GtJ2SSYOcXy3rm2Lq4ViE915BqE/jW0+Xz1X/nd6fDVWXiCf
         tKhEZr/WlLufJtdyaog9Xu9yW7Ek3sdBRyEPp0OfOZDZNEDx2OgwQnGuILBBj8SA3Rt2
         R1KMGtRss3wx0YlnbjYw/pQSRt9CK3cHJFhHCCBExJvpU27/hRFQqfG/IJzZxsBjbS1t
         hf3Z+wVhrcapQaM1BqW0tRksE4LV1U8Gs+vY8+FUD6oz2BkripieuwYFkmDqskazzjCU
         D4mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tGswOtodanwel2IDBIAfqg5vEy4MYkqoElkDuX/jHEQ=;
        fh=lr4BUh+V/3ZWjh6q3vbXPbagPu+DP6wU9Tb7zkTRytI=;
        b=cf5w9G+xmnElDVISs1UJnPoJk+321iMupkdKt/si3Yp+PZUub7D5KGeS5NQJoEngwZ
         ujkrs0mGvZlaQ9e5srRoFkZmnHfVkpDjtTFHkoER808taO4ux05qeAocsPSCxQJyCXqz
         mXwqm4Dq5cIMYNUkHXDoqQiOmGHpuiqFUhewWai/bHPVaKcc2MOJWZaUxG8a4e2LU8Kk
         GLjZOqhM71uywLBH4wIVz7vIEgGu1ht7fZFPjcTcafB0UDsA/HBts5fxim1wpiIcDHug
         MUlzIA3O8MMtNvjGwDxhs/MPvoJHcc0Siju5u8FiAxRwPPjUZdnCfv2qyWHH6zSIN9jV
         Pffg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796064188; x=1796668988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tGswOtodanwel2IDBIAfqg5vEy4MYkqoElkDuX/jHEQ=;
        b=pu3PqnPDufcGJ9IhiY8Sgd5WlpGhf4GeoFgEzTEkYncQC6zWryYzN5Ime7tTI6lEa9
         7wEOTHdg/JZV98Lwllv9yRVklGhK/+a+IQBYEIE1lRkg7OuyPspo2OEhx1hN+kiPBHW3
         TM+KtykIIFHUMzevJKT8Q3qGV3+7QS1TqUhkMQrUo5Hn96enteOBcn3zVNUCvFv4qCtM
         Y8HLv5qoBH/Gfk9JUXZzuYO635ApXLVbQBemSRTqcyh/N0bhGu+CQ8vHL3WEGR3MSzTn
         vNd7DmAV1EsAT60tKwMNbtImkJaHSRrPaZubcc18V3hzd3IWugnzX4dLjuUlMP+RhWAw
         IJ5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064188; x=1796668988;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGswOtodanwel2IDBIAfqg5vEy4MYkqoElkDuX/jHEQ=;
        b=lBC68+p93j0vDSjUFgQtB/lrLuKiNp1O+mNek1W6DfeXGFd8JTDdgJGH8s5fDRRWMB
         AzaKR8ICqoEQU2lv6zZBQuQdxtWT2B1oVLme9JYCW0Kt3XhcCi4L6lYMTCBnoMjsezr4
         ESnqJEZa4YVAIS7godHyDEpw5Xireco75dRB7/JXzOYpKUqguKHsXg63Axh77FaN4H9L
         BoVCgCAiD17xYU3iNxjD6SOZhK+QMqNqsv7rqd20ozJpLXkaSidYLbhntPxSUzqLtm+6
         ArVaZzaEdUbs54AjJ7DmmqD0gM1BTL/+p9xriWmlB2YfF8q1re+9fiT1E3Qix0B3PSkm
         6+dw==
X-Forwarded-Encrypted: i=1; AL+hErG1VFRylyc+rpFvX8ZxLak3p7VqPKf0T+qwZ62fjcUNE4qmKAlUjklWzrHwaHKpYUgvnFwBV19a0mqm8JoGQJoS@vger.kernel.org
X-Gm-Message-State: APuU4Z8jkh8a7jrRXNiEmVrC/sbkdcZcJw34uXauKyGb1YXt3/UyPHCI
	BDquEOQF2E/HC8ZhHYczvymRM6dR12EItDrccx6uLZesraMdbj//efqQv3Dif1auouOoyNMwcDe
	mF0mRK60etvR1DnYVE3Ot9W1BYi+GLLALxVzmOXf9
X-Gm-Gg: AZFdTZdqR4XG175E9mUNP9SDnb/QdpJ3CTL5DshKuRLcihji5YNBsQZMfK2pHWPPLk9
	Ju5KDjxH7Dvb9DUHozKEnRHFw49kg9Zcr6F1AsxoUqkByhjN+FzWmN9AqEYgXyPNpR9iGD/pi7f
	tvPZa2wYTfCL2Ywo7CkMgXYaYMXCI5Lx3HAbplnQPvo3yUUlDJ7Qd0ht6XdSWFWQrJe/OnQqzDD
	OR/Ng/cI6D6KP2/T33ifkSWJ84Ixr51cer4Rzs+aTFSK5o+NvrPp9YeQPkECj4buB4yBID0EZ7J
	iLRfvZqsjfH84ftmGNlmyNBOPnDpkIBbIXGe792RRqtLpfHdKFEQDLXMYRED/QlYSuKKC3M7Rkp
	i4T4+GKgQCxm59cCnTnxrVWY4THn+n56lyoBKWuJUXBRDLdc6vMV1MXVxNw8n5Fng+mA=
X-Received: by 2002:a05:622a:4d0a:b0:535:9aa3:5ebb with SMTP id
 d75a77b69052e-55d88ff9c22mr72589031cf.8.1796064187232; Mon, 30 Nov 2026
 10:43:07 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <80d983c5713537f5743b69e9b35ced1177e4732e.1795589380.git.irogers@google.com>
 <20261125123712.GP1813469@noisy.programming.kicks-ass.net> <20261125130233.GO2669272@noisy.programming.kicks-ass.net>
In-Reply-To: <20261125130233.GO2669272@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Mon, 30 Nov 2026 10:42:55 -0800
X-Gm-Features: Aa3M54rELbr61-VroTBlQXoFK-r82fVLP-R66Tc93SRMpxm0tVbU_yevbpTi4BU
Message-ID: <CAP-5=fVySYQe860+JMpTGm2RE=MPZQB_eKAoJrC-75mb+KY+GQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] perf/core: Add PERF_EVENT_STATE_ON to fix filtered
 event enabled time
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Andi Kleen <ak@linux.intel.com>, Dapeng Mi <dapeng1.mi@linux.intel.com>, 
	Kan Liang <kan.liang@linux.intel.com>, Thomas Falcon <thomas.falcon@intel.com>, 
	Stephane Eranian <eranian@google.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 5:02=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Wed, Nov 25, 2026 at 01:37:12PM +0100, Peter Zijlstra wrote:
> > On Tue, Nov 24, 2026 at 10:52:28PM -0800, Ian Rogers wrote:
> > > @@ -4134,6 +4154,21 @@ struct merge_sched_data {
> > >     enum event_type_t event_type;
> > >  };
> > >
> > > +static void group_set_inactive(struct perf_event *group_event)
> > > +{
> > > +   struct perf_event *sibling;
> > > +
> > > +   perf_event_set_state(group_event, PERF_EVENT_STATE_INACTIVE);
> > > +
> > > +   for_each_sibling_event(sibling, group_event) {
> > > +           if (sibling->state =3D=3D PERF_EVENT_STATE_ON)
> > > +                   perf_event_set_state(sibling, PERF_EVENT_STATE_IN=
ACTIVE);
> > > +   }
> > > +
> > > +   list_add_tail(&group_event->active_list,
> > > +                 &group_event->pmu_ctx->flexible_inactive);
> > > +}
>
> This whole thing looks dodgy as well. This feels like
> __perf_effective_state() needs an update or something.


Thanks for the review, Peter! I've sent v4 addressing all of these:
https://lore.kernel.org/linux-perf-users/8b61be11e09ae7f663253cde769eff5456=
ebc263.1796063587.git.irogers@google.com/

- Took your state diagram and comment cleanup in perf_event.h.
- Updated __perf_effective_state() and perf_event_set_state() so enabled
  (ON) siblings inherit INACTIVE from their group leader, removing
  group_set_inactive() (while promoting ON siblings to INACTIVE on
  flexible_inactive if an INACTIVE leader is detached).
- De-duplicated the pending_disable path in event_sched_out().
- Updated merge_sched_in() to branch directly on group_can_go_on() and
  group_sched_in() rather than testing event->state =3D=3D ON. In
  event_sched_in(), reverting the speculative ACTIVE back to ON keeps
  siblings in ON and matches group_error: rollback so merge_sched_in()
  remains the single place transitioning ON -> {ERROR, INACTIVE}.

Thanks,
Ian
