Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235879;
	b=fCtG1a+SpzJfwp071ka7u4vy0pZEXWAAFZoy8XW/5U8TqwRrz3tq/nxYW/o4FG6OUCVN
	 Xy0pLoZDtVixeET05admr5JCeBvBPljEDmlXDNYUrbaEJdF/TZLaQeRV5t4uaMkwKD6bu
	 m923gghpsEPBOuNXxCt/ysDVna5l1CM2ZYmxSKhqAOxYWqyxPFJL0/duFUwBnEzZexbCJ
	 Rld1eLHJioXT7dWHcbHTAiaOOCAB90qRj9lGoWzfQC7uJYGyfdV3WoA0ugWzF2iQZzw3L
	 VH4xmfvlJo7xFpHuUIMQYz2smoPigUkvFU8DSyYQAhOZ3eB/6mb8pMOl0omjGQLTCxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tVuMgifrZftgiXksAkYoJqn6wMEcpr4mZSTyhPeIiV8=;
	b=aTFDQoYzSx4mgGYMK18DBEnyTFubT0nVX2SEvMHbhv55Rk36GEJGDlQiokTpwNgZQ2rQ
	 Atquoi5QI6jQrZXeIr7zo3s3cxoVE9CZKYfWA/i63gQ4hluoH2xMEtVBXblkmDd41E+/v
	 Ia2nUyyIP/+/VVdHSLB1zm2hc92JdHjORgEZ+nGTMtQbFrKwRdaLfQaoZOHGOQJAKAaZf
	 kQxl599FIOARwd0Mqxl/17fIsC5svTVjGS3+izbBKt57pIQLzx5rAx1eFMetO5usLImNg
	 sR+POI8kBxLDpXufNb5k0SYALmhit1JjVog4pPq+kM7wecRc4/xzNW15A4jlfyBIczw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ooOVZbw+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A94606A32D
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A94606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ooOVZbw+
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55be673e029so9941cf.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 10:24:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235878; cv=none;
        d=google.com; s=arc-20260327;
        b=dHS6Cuf6lUXdWoPiMKHzmnnPA8LOeBfi+bZNZyAmrtWQsYyuMJTs1tZ7dIIxqS+I0/
         cmFthUhvK7Q2EpDG1M3dJnFhYh/Q2YFIaOrlgScTdHeee6wtOkpfuK9QT7/FL32w3SrS
         8yO0uxFlSflGrRpC8L1uEquacJj7oLJcgOknmonDXx3GZHckz6YSGFxNiovMx0IS877s
         iQv+zczOo2ulSN4vofTNrOnljCI5r63r0MRdiixX1/4JpauJ7jWm39eN7l+toI/D7uqb
         rw7J8pYVW+9lmlmMJFxntRteNg9rKhGSUteHG8n4nHtE5UNOG14ITuA2DxyBVCmqv9vS
         XaoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tVuMgifrZftgiXksAkYoJqn6wMEcpr4mZSTyhPeIiV8=;
        fh=28id77+pOUL/MYp+a46ydwO6Lz2jtkUBLd+YYWp04aQ=;
        b=h8AACG2wGxP6DwBwe03oM4O1EUy+93F4WzKbxUwJOmQyQHWsMVINnfLOFJe9lrwMtl
         BLuPleHQOGg6kryTlhTFBoZeN0WUFCuCZL7YtFQ/adAuV2W7ZycNNrfPnhWCL8L8YFUX
         lihiHqO6Q0x4o7HZl2B1DNzFH8k7Lf3R9Rb9oL6ETE3isSNReEMTomsM6AqPOZM3etNO
         aUthQM8qgAjRANwl86v9sPybu6n0VNzRRTsYsQ4Oaw8/HfSPKj8YQ5bNMe2BSTwC8AMc
         EeqVSBOpHwaBCkqtWOm2KdyA6l0DclbCAPjMjtCJnSS+XOeefdUlG6vg45wnU/A/NBez
         if/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235878; x=1796840678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tVuMgifrZftgiXksAkYoJqn6wMEcpr4mZSTyhPeIiV8=;
        b=ooOVZbw+F0/Y3aascPgWexQukDMg1dyhg9BWpd0tyWt2ZjCM8QP3yQ+9NC9NToXp0R
         g4LTMQjaybM3casJYii4um9HWdk+bn4PzmbO3YpYbD0RXu9fn24WX02QJn6xCPa4vAQN
         ccoksKN3L18h/kUVVMqChXhBDCoy9WTUAPh6pv+7uViEJBPGqjzmUTDrhQDMfvi7SXfL
         VW5pCg3vTnU5/RO0zhlDY0Z2qLjfAA7SpoRlT/AfLmet/jnXTJ8I+BL6BnDjvPOUzCfp
         1Syt+gxq0h4Uzchzz6ApfedAiVUYvmK8LXkMY7OOs5VRTx99d3IOnVwnmbmdc1jaufQp
         7IdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235878; x=1796840678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVuMgifrZftgiXksAkYoJqn6wMEcpr4mZSTyhPeIiV8=;
        b=BZdRJWRIwINLCn/M34jJ89euPtCtC4FHXJnY8R7LJEPwRIBx1Ac/zVqj3UOeQQcojt
         XAapHg6iEyputB7YhynVBFzEIRq/8KwPFlky60eGltgYFoyouVpBslB5AGmBI5zKpAuk
         fzTSk/i300f/goM8wHFbIxoMZD96HlwEj8OmTr40+q3xGdOrvrfMj4D4+vdxyOzHbmBd
         3aF+Eo//i2JERd7du7bmwXJ1bIJb9Zl7J7A62Ll3DE5/gGTeI1MBfDMYOo9wpEgA2J9l
         ZPIK5ksfafjYA9NDoAwPl/33T4ZfEXavYKikE5xB87vpiHtNZVD/ta6JLv2607KyNb53
         LQsg==
X-Forwarded-Encrypted: i=1; AL+hErE0Mt5CBxYVphZjgIy8aRjOnWNDDkqPhPqzaDlQYm/Tp0iM6lQvNuDLDIlbtOPiB8Zt8KRe4ZUkxppnQpVxGoDc@vger.kernel.org
X-Gm-Message-State: APuU4Z/eoGrQAqlznorUPPh9AaL+TOMQ19kH/20w4/NlnpHs3yvUUY3q
	L8krszqJqX9D0b/KnbNpuA+0OFt1hFkKUY+dNfQTyBU7RUbObEro2+NzMtce2g4Qeg30R8Wu/7X
	IyfX1MDJI8WdmY/xkkBCLDMRA4jjFqDUBTl3lP+j1
X-Gm-Gg: AZFdTZd7o6Kz8dlcCDWxrmoaB6drnuxS6OuuH3MCFOHOyAwhGJ6121vO2G9M4Ee8UfZ
	bgvCQ5/MG5w7DFELGtDYMBXLcYh4KD/cKJzqudns6V8Yw/m+r/YPrZ7shV7gpx6g01J2p+3GJ7q
	uoxwKeLJLCOsu/+Crw0xSAcsQcQTBZ560/mfSZ0YPp+I9hi8JF1J7Ej4qwxnRolQBn6z/mY+S3/
	vMQBf/qI7e8KxIbY+QJi0MnEIhyqycrWmm8a9MW5lYOnTXeZM1loNvD4BWc1PacPDFye1QDpb7q
	zxaSxgGbAwwm7/zPyR5gLgSnKWC5gtrpxQfK5FYYRTSty+ZuRGIASbFaBxi/BKeuqM/5ASNoJ0U
	/FCm7BsvD7OrXSImFWZJOhDzX5s1ohKwOjUEZdOSwJ3dIwTDWTjY/IzD/TlELhk/ysgo=
X-Received: by 2002:a05:622a:a888:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55e1af2ffc9mr19472141cf.14.1796235877283; Wed, 02 Dec 2026
 10:24:37 -0800 (PST)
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
 <20261125123712.GP1813469@noisy.programming.kicks-ass.net>
 <20261125130233.GO2669272@noisy.programming.kicks-ass.net>
 <CAP-5=fVySYQe860+JMpTGm2RE=MPZQB_eKAoJrC-75mb+KY+GQ@mail.gmail.com>
 <20261201091858.GE2883950@noisy.programming.kicks-ass.net>
 <CAP-5=fWpyX6DKxRV_8o8XeCM00_3MhUNuLfyzHhfZBH9UMocXQ@mail.gmail.com>
 <20261202101737.GF2883950@noisy.programming.kicks-ass.net> <20261202142639.GE83911@noisy.programming.kicks-ass.net>
In-Reply-To: <20261202142639.GE83911@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Wed, 2 Dec 2026 10:24:26 -0800
X-Gm-Features: Aa3M54pa3qq9rRZKatm6sWvGqOgmgwMaSl1hdd18ekv34BvcADF2TuYbiNwr_WU
Message-ID: <CAP-5=fXDz_Nrw0FmY+Dt6dnUkCeoZXTQbFL9PrzTJN_woK55VA@mail.gmail.com>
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

On Wed, Dec 2, 2026 at 6:26 AM Peter Zijlstra <peterz@infradead.org> wrote:
>
> I'm not sure I got the purpose of that flexible_inactive list; things
> seems to work fine by throwing everything on the flexible_active list.
>
> The actual active events are first on the list -- per construction, so
> the rotation stuff should 'just work'. And the frequency thing already
> filters on '=3D=3D ACTIVE'. And I don't think there are other users of th=
at
> list.

Putting them on flexible_active is much cleaner =E2=80=94 it drops the extr=
a
list from perf_event_pmu_context, removes the second loop in
__pmu_ctx_sched_out(), and turns perf_promote_sibling_to_leader() into a
one-line check.

One tiny ordering edge case to watch with sharing flexible_active: if an
ACTIVE flexible group leader is detached (DETACH_GROUP) while INACTIVE
events are already on flexible_active, perf_promote_sibling_to_leader()
using list_add_tail() would place the promoted ACTIVE sibling *after*
the INACTIVE entries, so ctx_event_to_rotate() would then rotate an
INACTIVE event instead of the ACTIVE sibling. Using list_add() for
ACTIVE (and list_add_tail() for INACTIVE) in
perf_promote_sibling_to_leader() preserves the active-before-inactive
ordering.

> All this does mean the 'enabled' time changes meaning, but I could not
> convince myself that matters for anybody.

Right =E2=80=94 for filtered-out events (hybrid PMUs, task+CPU, cgroups),
enabled time now tracks time the event was actually eligible to run
rather than time while filtered out, which aligns with tools assuming
enabled > running implies multiplexing and scaling by enabled / running.

> Is the Fixes tag actually correct; did I really break it? The enabled
> time has always been about >STATE_OFF.

Good catch - you didn't break it and I agree we should drop the Fixes
tag. Enabled time has accrued whenever state > PERF_EVENT_STATE_OFF
since the original OFF/INACTIVE/ACTIVE state machine, so task+CPU and
cgroup filtered events behaved this way even before 0d3d73aac2ff or
PMU-level filtering for ARM big.LITTLE (66eb579e66ec) and Intel hybrid
(f83d2f91d259). Hybrid/big.LITTLE just made the problem much more
visible in practice because unpinned per-task core PMU events routinely
migrate across core types and get scaled as if multiplexed. Dropping the
Fixes tag also avoids pulling a change in total_time_enabled semantics
into stable kernels via autosel.

> > - For event_sched_in() / merge_sched_in(), do you prefer keeping
> >   event_sched_in() reverting its speculative ACTIVE back to ON (with
> >   merge_sched_in() doing ON -> {ERROR,INACTIVE}), or would you rather
> >   see the state transition structured differently?
>
> I got rid of that speculative 'ON' thing, but I'm not convinced of the
> result, see below.

Replacing event_update_userpage()/group_update_userpage() in-place with
event_set_inactive()/group_set_inactive() looks much cleaner than the v4
detour. A few bugs I spotted in the draft patch above:

1. In group_sched_in()'s partial_tail loop:
   - `if (partial_tail) perf_event_set_state(event, PERF_EVENT_STATE_INACTI=
VE);`
     is missing `if (event->state <=3D PERF_EVENT_STATE_OFF) continue;`,
     so it will transition disabled (OFF) siblings in the tail to
     INACTIVE.
   - For a *pinned* group that fails on a sibling or commit_txn(),
     group_error: moves all siblings to PERF_EVENT_STATE_INACTIVE while
     merge_sched_in() only sets the leader to ERROR, leaving the
     siblings stuck in INACTIVE (so if the leader is later re-enabled on
     a filtered CPU or detached, those siblings remain INACTIVE).
   - Similarly, if __event_sched_out(group_event, ...) in group_error:
     consumes pending_disable and moves the leader to OFF, siblings
     already transitioned to INACTIVE earlier in the loop remain stuck
     in INACTIVE when merge_sched_in() exits at `state <=3D OFF`.

   Since merge_sched_in() already calls group_set_inactive(event) for
   flexible groups (and sets ERROR for pinned groups), having
   event_sched_in() and group_error: simply roll back to ON (no
   __event_sched_out() or partial_tail) avoids all three cases and keeps
   the single ON -> {ERROR, INACTIVE} transition in merge_sched_in().

2. In __perf_event_enable(), without __perf_effective_state(), enabling
   a disabled sibling while its group leader is INACTIVE needs to match
   the leader's state:

       if (leader !=3D event && leader->state !=3D PERF_EVENT_STATE_ACTIVE)=
 {
           if (leader->state =3D=3D PERF_EVENT_STATE_INACTIVE)
               event_set_inactive(event); /* or set_state + userpage */
           return;
       }

   Otherwise the newly enabled sibling stays ON and accrues 0 enabled
   time while the leader is INACTIVE (until the next rotation, or
   indefinitely if counters are held by pinned events).

Happy to fold those into your version and re-test (including hybrid +
pinned-blocked/rollback tests) if this direction looks good to you.

Thanks,
Ian
