Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143689;
	b=EZHv1e0SlsUl5GkhibtZ7YtDT5eNSoXdvVMRZhRYmz1ZUlFWHhZ1vmMpPoWE/bnPaUpp
	 cGOETHEJElpDPCDVYSyKE3aL26C/u4MoAPc19wdV3ZSEIdZYr+p5OBRgyCtDblvCQGoSc
	 rZbGJaLDyqjExLbfcDLWU3cQEuKkpANSGbspOihk3YLAnLDqWA3xYkW6Kf/I5x6n95r4N
	 BBrdneN+xoe6pSqjvOG434u74ZZN1qbxTtZwvVUbrBO6NzvdNI2pAZaiU5hrHVD9WJ/hl
	 4V8G9M4efkrimri/8AQ/80MXvuZLY6xgYtjeoLwqccAp3ukFIrdqW5gBxa6Y4vn7Hkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9731d9S18flPFHFQ9tq7uXN7HxcoBqbsS+uwVkFyrTo=;
	b=p9b4Em9/QMurAwG8CzNMX6Ngc0EPCOsuXgdXzEEGFLHVUHXtJzbeKrrXFvPomhJo4f+Z
	 P8aq0Glb3QOAmUSwgvuXJuRJdbSIB96KjcsdE0KaeaBekNo8MFg9S0f9ztToLVvsk96SH
	 2fSzJzv+/PeSvYUDIRpjZFxSguV5QYSjKPxZCnijWhDyAWrKucXYUwFfxg1POOTmZkL6M
	 rcj2CF8POyOh4uyGIeMFHVXocCTdVVn590gse4QQ7X38xOHmX8MdUqj87QeQxTVxqieoJ
	 8RQTxuKHSPn6ng7fgxv+MnQZS8/gMlvNTmtjCdy7xvOp8G//z/oCUiJjZCHwNZDOb7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GwjBAZsp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540AA606A322
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 16:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GwjBAZsp
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55c7445cf85so2693091cf.1
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 08:48:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796143687; cv=none;
        d=google.com; s=arc-20260327;
        b=Ko8cKW+/8n9kSlVcUVuds3Z8GHSkWHeCCvVVdi2ZQ4dmV0QHJ33bk/bARr10hJ4AGW
         9HVcieYIfwAgSLx9Z2vq26dRZlzpQRB2G7Joe6Qfo1zEcsusVFH/3Oy2rkQSyB+7wuWU
         qWZn41KlPL+7tm3GyJD2dNzLfuTr70E2n0JNmH9FnllpsM/9SbBtbqN4T3uetZCR0uTu
         joOMLAwGRfLJm/RbQZuQG/CuMcVJ0JnG3tCYWZGvW/2qs8ujdrgco3PDLN+PlTwJNi/r
         d0Iv462HcAvfMek3cdlFFiu4Fg09Clv+irX1WnfsFwR7h5ILlyvcnKHgytsj4yTwOcCG
         hIxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9731d9S18flPFHFQ9tq7uXN7HxcoBqbsS+uwVkFyrTo=;
        fh=6jP5sxkYQEwa8MVLlV8GcNvSVmx+gJhnayQlpEGWpi8=;
        b=liqRj2eZ+NM50L8iMnhTkVLQ6XF7U7wz3YZvk2leMSDxA2uoLTWoEJTXp4ms5elDju
         JpBAK5RhXYcrVtJsI7Z0qZYjp83Uszr702FtmeB+0iC5nmh15Jnl7lyIfuVdfUk6b1g9
         +9CpTiUJv4/YkgN2iEDxWZ0HypuK+wkqfuC2Xgq3a2gR43oXMg44agttVhT/TyMxtZNt
         DO577GgS55GKhmU5fN4pReUKdgbCe9HngcaDwKnGJrgWospWBUBroNS48Hi3VdKatstT
         AmjNiTH5g+hnaEU/Ayz6DfFpXjLpMdyWer/gzAm3HST47EKY1GURwLVFiZapdbKeD5Xi
         oMxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796143687; x=1796748487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9731d9S18flPFHFQ9tq7uXN7HxcoBqbsS+uwVkFyrTo=;
        b=GwjBAZsphS8KBiyx62+qYirA/2IP+VIM+BmaX+H4xOEdaTAFLEAFJ2MUSY388OGvZz
         LNIBXT6+YDcA3ZQpqS+7XC8LwFrXzXejFY+JE/M42f+WdsjFli4IwMWit2frBZE7XLU0
         hz96rxOj3y17aOX+wnVC3y7kvBHvlOvSkmVbVP4GeqOW9Ey0eQJJ3ufEPDYO2UcEob79
         wvzf5RBIrzrky42SZGLsI7/Db+jb15qv64+fJyFujY9Dj7xl6lHsoOKj3oEXZICpvy76
         EZid4W2LWKd7e1dRkuw5yAtNoWx63moTLmu9KwxPVYjozTSss2If5KKHgMmwafBfG1K8
         McJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143687; x=1796748487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9731d9S18flPFHFQ9tq7uXN7HxcoBqbsS+uwVkFyrTo=;
        b=0c+0pT+nKlcmVEoYlu3gak1d/zKVJ9kkbu96/rJMxEHED/Qs7CH6jgyuyCB9Kw9dpG
         6GoLZ8DyGeftL0RVtU36m6oDaTOCi6pt6ntvWu3TkpgTs7YmVfJ+EVxY/z7tu9843mWN
         awKWdHUL9TIxXyBrClYdsHg+SzLZaNFO85s99oO3W5VGRhGlZYaHx6N6rEVFCbCKupGq
         nFoIixOR1LDfBHK+YRDbi8qzl/YyDpUBfiKKsWxiMFxVPuaRDIzj1c7VdsQG945D/ja+
         e+Ra8c3ilE71ud7bhu/UQCyG9leU5NSwhBS3Ycp99jn/tKZIlIJh1pZ5nKIrQtL2a/Qz
         gnCA==
X-Forwarded-Encrypted: i=1; AL+hErHmlH8VLUuxgYxc2SZqulNn7VaBJbwiT/8Bs21r7D9g2EidGEuudQ8EQ91lXL7actntrUI6g16KORBojiPNcokB@vger.kernel.org
X-Gm-Message-State: APuU4Z9gXUSpGixknXOJ4OnROs8f7VviBsfASHIdqGfF0XKM/TUdEDVw
	0xNsQuLcLWDP29Y/SLvib/9a3ikOiQcHtfQOMGmKytDVhCiHyjcRAvqLNgyyCQMBr8HttIZnbBi
	0YjPiNNtn22s2pnxLmXCf5lZson65VQ1ChJQmIWtg
X-Gm-Gg: AZFdTZcTsqQ2Ufu1bxGQHkMMoeL+oOjtnGt6d9HODI9Nsd1jedL7jGsoYPmCNa4g0TP
	wTbebdDUOq898LxOmGHhcJh4ZHXH3lvC+Ve4MtTNyo2+bClzmhr5iYgL222CWVGiXOs+/dhj/Q7
	yWTAVgG8pSFQUXxmgaOcgMvZWPONtMFWJDCuD8x+1+1xNdApcznQIsCTncEDs3ZGhpZC0NHKnax
	+Qqds91MxeM/l8tWMLSfTyuHyMh+k6YntrIfy3gLsL59Jn9ogsXMfUnYLKKXDVnsbBj8Fy3TcaR
	pVYyE6KqAJiVrn6pxLF1WbqrU07kkSyTO0sNkyxih9ZUAt4FJGoXMlAS8cQVfQ6n4HyH5uhV11t
	vCYRPJj0wZBHjICGyeWFnN7mWkNoCJ3wi+whNjr4cnPFVoqr4KLIy9H4vSv5O6pRuVHg=
X-Received: by 2002:a05:622a:4d0a:b0:535:9aa3:5ebb with SMTP id
 d75a77b69052e-55d88ff9c22mr94369591cf.8.1796143686301; Tue, 01 Dec 2026
 08:48:06 -0800 (PST)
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
 <CAP-5=fVySYQe860+JMpTGm2RE=MPZQB_eKAoJrC-75mb+KY+GQ@mail.gmail.com> <20261201091858.GE2883950@noisy.programming.kicks-ass.net>
In-Reply-To: <20261201091858.GE2883950@noisy.programming.kicks-ass.net>
From: Ian Rogers <irogers@google.com>
Date: Tue, 1 Dec 2026 08:47:55 -0800
X-Gm-Features: Aa3M54pN_LXvd-gLI85ADiIHFqwd607PMV_Mwz6luQKNGWSE064_-b97gvTraGI
Message-ID: <CAP-5=fWpyX6DKxRV_8o8XeCM00_3MhUNuLfyzHhfZBH9UMocXQ@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 1:19=E2=80=AFAM Peter Zijlstra <peterz@infradead.org=
> wrote:
>
> On Mon, Nov 30, 2026 at 10:42:55AM -0800, Ian Rogers wrote:
> > On Wed, Nov 25, 2026 at 5:02=E2=80=AFAM Peter Zijlstra <peterz@infradea=
d.org> wrote:
> > >
> > > On Wed, Nov 25, 2026 at 01:37:12PM +0100, Peter Zijlstra wrote:
> > > > On Tue, Nov 24, 2026 at 10:52:28PM -0800, Ian Rogers wrote:
> > > > > @@ -4134,6 +4154,21 @@ struct merge_sched_data {
> > > > >     enum event_type_t event_type;
> > > > >  };
> > > > >
> > > > > +static void group_set_inactive(struct perf_event *group_event)
> > > > > +{
> > > > > +   struct perf_event *sibling;
> > > > > +
> > > > > +   perf_event_set_state(group_event, PERF_EVENT_STATE_INACTIVE);
> > > > > +
> > > > > +   for_each_sibling_event(sibling, group_event) {
> > > > > +           if (sibling->state =3D=3D PERF_EVENT_STATE_ON)
> > > > > +                   perf_event_set_state(sibling, PERF_EVENT_STAT=
E_INACTIVE);
> > > > > +   }
> > > > > +
> > > > > +   list_add_tail(&group_event->active_list,
> > > > > +                 &group_event->pmu_ctx->flexible_inactive);
> > > > > +}
> > >
> > > This whole thing looks dodgy as well. This feels like
> > > __perf_effective_state() needs an update or something.
> >
> >
> > Thanks for the review, Peter! I've sent v4 addressing all of these:
> > https://lore.kernel.org/linux-perf-users/8b61be11e09ae7f663253cde769eff=
5456ebc263.1796063587.git.irogers@google.com/
> >
> > - Took your state diagram and comment cleanup in perf_event.h.
> > - Updated __perf_effective_state() and perf_event_set_state() so enable=
d
> >   (ON) siblings inherit INACTIVE from their group leader, removing
> >   group_set_inactive() (while promoting ON siblings to INACTIVE on
> >   flexible_inactive if an INACTIVE leader is detached).
> > - De-duplicated the pending_disable path in event_sched_out().
> > - Updated merge_sched_in() to branch directly on group_can_go_on() and
> >   group_sched_in() rather than testing event->state =3D=3D ON. In
> >   event_sched_in(), reverting the speculative ACTIVE back to ON keeps
> >   siblings in ON and matches group_error: rollback so merge_sched_in()
> >   remains the single place transitioning ON -> {ERROR, INACTIVE}.
> >
>
> I've got to ask; are you vibing this? There seem to be random changes in
> the patch not listed above that make review harder than it wants to be.
>
> Eg. there is now a shortcut in group_sched_out() that avoids iterating
> the siblings when !active. This then leads to other weirdness.


Fair criticism - I used an AI assistant to help iterate and test
between v3 and v4, and I didn't keep the v3->v4 diff tight enough or
list all of the resulting churn in my reply. Sorry for wasting your
review time.

Specifically, the unlisted changes in v4 were:

1. group_sched_out() / group_update_userpage() move:
   Once siblings stayed in ON (inheriting INACTIVE via
   __perf_effective_state()), group_sched_out() iterating siblings would
   hit `event->state < INACTIVE` and skip updating sibling userpages.
   That led to moving event_update_userpage()/group_update_userpage() up
   in core.c, calling group_update_userpage() from event_sched_out(),
   and adding the `if (!active) return;` shortcut in group_sched_out().
   Looking at it again, calling group_update_userpage() inside
   event_sched_out() and moving those helpers 1,600 lines up is ugly and
   unnecessary =E2=80=94 if group_sched_out() itself handles the !active ca=
se
   (or updates userpages there instead of in event_sched_out()), none of
   that weirdness is needed.

2. READ_ONCE() in __perf_effective_state():
   Was added so `leader->state` isn't loaded twice in the two checks
   from lockless calc_timer_values() callers.

3. `if (event->state <=3D PERF_EVENT_STATE_OFF)` in merge_sched_in():
   Previously implicit in `if (event->state =3D=3D PERF_EVENT_STATE_ON)` to
   avoid overwriting OFF if group_sched_in()'s rollback consumed
   pending_disable.

4. `bool inactive` passed to perf_group_detach() /
   perf_promote_sibling_to_leader():
   Because siblings now stay ON, __event_disable() clears the leader's
   INACTIVE state before perf_group_detach() runs, so without recording
   that the detached leader was INACTIVE, promoted siblings would stay
   ON and stop accruing enabled time.

Before I send a cleaner v5, I'd appreciate a quick sanity check on two
things:
- Is the `__perf_effective_state()` + `perf_event_set_state()` direction
  for INACTIVE siblings what you had in mind (with the group_sched_out /
  userpage weirdness cleaned up)?
- For event_sched_in() / merge_sched_in(), do you prefer keeping
  event_sched_in() reverting its speculative ACTIVE back to ON (with
  merge_sched_in() doing ON -> {ERROR,INACTIVE}), or would you rather
  see the state transition structured differently?

Thanks,
Ian
