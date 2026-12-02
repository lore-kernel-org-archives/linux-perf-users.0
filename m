Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199705;
	b=Rs7SLmcyXS/MuOfvIl1puGYHg8JGuAqHsoYqqyex9n9IydTG0dBYO2/kbc1TUCHk3ce1
	 90cB6UHghF9H1rMoxUnu+Hf0sQF7Wi9wEqvC+QvsmO9bei/3SPepfYZcmWbvVyX3SPynf
	 1HH6R7A/ArH8wwbRPO2BjHgXytvvCN4KEqFNH9AErMuMd+8KRN4yFknnt25At2nO8hU7O
	 FiUhkx+JjlpkC0C1BDybVTthiAK5X4jPBctPZiXNf/wY1LrW4cpa262QrK6tDBpPV3IzG
	 +V6FiF8GCcck7/1pcTsb+6D6heoD0OP+ZqW8WsnPYfxp7JSPy7KoImfZqL+T2WAbD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=t0Sv6g27me1qFKkmfB857dpu9EdFKGwUgR7MLDRWo3c=;
	b=2wfX4Icn68SOezBpVjNM5470pP+TKFmPpsBJvtZ61ZH3rGTSxfk1S+/QW8BYxh32Ic13
	 6nriTik+T79pLzkUuDWItE4e6pjj+psGc9M4KpxawaY+QIltY/TffijvnXZKH4O6JiWks
	 g1Qpj8Le+ZWm4efrQeGSX6G3Mf2gKbdcpbsvE56vbKGgiXSYS1UiLvXlPefAhahuwNNeb
	 TWQNbXTkcNMV65NqrB+7re6nzhmg8hNAKk6spxolHN74I0GK1+LpKSe2T3wdu7VGLVYlp
	 pMIch/TGI5uBmUYVsdb5Xa6lsIX7J45WxfmFes28JqvLGutPpquK18c52jvvWaxpG8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z07XUQ04;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CA8606A681
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 08:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3CA8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z07XUQ04
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86287b38a31so12660112a34.3
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 00:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199704; x=1796804504; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t0Sv6g27me1qFKkmfB857dpu9EdFKGwUgR7MLDRWo3c=;
        b=Z07XUQ04Jg1zld/gzvWxPW65betiKy0Sobwpyu08V/ON8rUbAxgslhRcw6+jdfVslr
         hTBFa3ATWJvdjnX194icN9LOl1LXdl9FumFz6TSp0fPSi1C6+pTBMBZ7Gp7PGFMZZtLV
         P80sX+V/n5yau7wSRYRfhGZ3WGK9+Km0xL8we2wvfmttlH/5NUV+i7FDHBP5m5ASior7
         s/4pwgbO193UkpR9w6xnv+VKA3tjja8WCNDwb51+t5L9vAtsVxDXB5A0X/nf8YqhOkdk
         4Zb5TIYx7Ee1spAiKhBHyqtCCBVFP12N8LtXAOO3AcN75sx+1EkWBeXwf+t2LwwZP2pc
         PRFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199704; x=1796804504;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t0Sv6g27me1qFKkmfB857dpu9EdFKGwUgR7MLDRWo3c=;
        b=IyUEwxG1/gCfljWdq+UZeBvrke/0JOw0qz/Nwp0OrzN+xOWw9rG+27mwGDUnCVL5/j
         6w+MFGn4NZB2rLdbiOG+sMPMCsD/785cBB2kaz3f95H2NHm8R9jMIb+GKg/qSoE9YcuJ
         cpkPvMxR6IeOG70REJYjYM5UeR0fstPjo6Q2fkq/JBAC0LWzQbKtmMnyDUm+PnLbLCsS
         kltohZHlZ5ZMZS00UBzKLpCx7ejYOfyjGlt54f2IiKqkzj1td8H+wLP37VFZughan1+j
         5gIw0F81gndFot4kLe0gADqOR8fArtjrJBrllHbuA5V6GLkolD7RF3hI/q4kaV6muLfE
         jZcQ==
X-Forwarded-Encrypted: i=1; AL+hErENciDRTdvWqHrd5eOcs528VcNYNjA17EfmUVZVr1lIN81eTTOCzfig0G1uCIAGA4wDhpSpTtHAgiJ/Bp9SvU43@vger.kernel.org
X-Gm-Message-State: APuU4Z8S02icsaUiSyklFTQ5l7UhmOQg3nWtk6z8sYrch1LyVoodvIPF
	5m0jv0zWue15MbclDQDrb82I5sNlSyUNHAwF9+mST7oS88ZotSxowKErCFIbDF5heo4SQzdCla6
	aWXPeB60Pzg==
X-Received: from otng11.prod.google.com ([2002:a9d:6a0b:0:b0:862:94a8:fa5e])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2318:b0:7f6:96ad:36a8
 with SMTP id 46e09a7af769-8631593a1bemr38802393a34.8.1796199703373; Wed, 02
 Dec 2026 00:21:43 -0800 (PST)
Date: Wed,  2 Dec 2026 00:20:53 -0800
In-Reply-To: <cover.1796199085.git.irogers@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796199085.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <62816a31f3392fc4c85583bde51adad7c18cb44a.1796199085.git.irogers@google.com>
Subject: [PATCH 02/36] perf pmu-events: Fix Simplify() and Equals() bugs in metric.py
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Sandipan Das <sandipan.das@amd.com>
Content-Type: text/plain; charset="UTF-8"

Fix constant folding and equality bugs in metric.py:
- Operator.Simplify(): evaluate constant expressions using Decimal
  matching perf's expr.y semantics instead of ast.literal_eval(), which
  raises ValueError on *, /, %, <, >, &, |, and ^, and check
  isinstance(lhs, Constant) on the simplified lhs rather than self.lhs.
- Function.Simplify(): add the missing return on d_ratio constant
  folding and evaluate d_ratio/min/max directly instead of calling
  ast.literal_eval().
- Function.Equals(): handle one-sided rhs is None instead of returning
  True or raising AttributeError.
- Constant.__init__(): normalize -0 to 0.

Add unit tests covering these cases and aggr_nr() parsing.

Fixes: 40769665b63d ("perf jevents: Parse metrics during conversion")
Fixes: 3241cd11d9a0 ("perf jevents metric: Correct Function equality")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/metric.py      | 50 ++++++++++++++++++++++------
 tools/perf/pmu-events/metric_test.py | 40 ++++++++++++++++++++++
 2 files changed, 80 insertions(+), 10 deletions(-)

diff --git a/tools/perf/pmu-events/metric.py b/tools/perf/pmu-events/metric.py
index f5d81eccd5c3..04bb29ce7722 100644
--- a/tools/perf/pmu-events/metric.py
+++ b/tools/perf/pmu-events/metric.py
@@ -273,9 +273,32 @@ class Operator(Expression):
     lhs = self.lhs.Simplify()
     rhs = self.rhs.Simplify()
     if isinstance(lhs, Constant) and isinstance(rhs, Constant):
-      return Constant(ast.literal_eval(lhs.value + self.operator + rhs.value))
-
-    if isinstance(self.lhs, Constant):
+      l = decimal.Decimal(lhs.value)
+      r = decimal.Decimal(rhs.value)
+      if self.operator == '|':
+        return Constant(0 if l == 0 and r == 0 else 1)
+      if self.operator == '&':
+        return Constant(1 if l != 0 and r != 0 else 0)
+      if self.operator == '^':
+        return Constant(1 if (l == 0) != (r == 0) else 0)
+      if self.operator == '<':
+        return Constant(1 if l < r else 0)
+      if self.operator == '>':
+        return Constant(1 if l > r else 0)
+      if self.operator == '+':
+        return Constant(l + r)
+      if self.operator == '-':
+        return Constant(l - r)
+      if self.operator == '*':
+        return Constant(l * r)
+      if self.operator == '/' and r != 0:
+        return Constant(l / r)
+      if self.operator == '%' and int(r) != 0:
+        li, ri = int(l), int(r)
+        # Match C integer remainder (truncating toward zero) used by perf's expr.y.
+        return Constant(li - int(li / ri) * ri)
+
+    if isinstance(lhs, Constant):
       if self.operator in ('+', '|') and lhs.value == '0':
         return rhs
 
@@ -395,11 +418,16 @@ class Function(Expression):
     lhs = self.lhs.Simplify()
     rhs = self.rhs.Simplify() if self.rhs else None
     if isinstance(lhs, Constant) and isinstance(rhs, Constant):
+      l = decimal.Decimal(lhs.value)
+      r = decimal.Decimal(rhs.value)
       if self.fn == 'd_ratio':
-        if rhs.value == '0':
+        if r == 0:
           return Constant(0)
-        Constant(ast.literal_eval(f'{lhs} / {rhs}'))
-      return Constant(ast.literal_eval(f'{self.fn}({lhs}, {rhs})'))
+        return Constant(l / r)
+      if self.fn == 'min':
+        return lhs if l <= r else rhs
+      if self.fn == 'max':
+        return lhs if l >= r else rhs
 
     return Function(self.fn, lhs, rhs)
 
@@ -410,9 +438,9 @@ class Function(Expression):
   def Equals(self, other: Expression) -> bool:
     if isinstance(other, Function):
       result = self.fn == other.fn and self.lhs.Equals(other.lhs)
-      if self.rhs:
-        result = result and self.rhs.Equals(other.rhs)
-      return result
+      if self.rhs is None or other.rhs is None:
+        return result and self.rhs is other.rhs
+      return result and self.rhs.Equals(other.rhs)
     return False
 
   def Substitute(self, name: str, expression: Expression) -> Expression:
@@ -494,10 +522,12 @@ class MetricRef(Expression):
 class Constant(Expression):
   """A constant within the expression tree."""
 
-  def __init__(self, value: Union[float, str]):
+  def __init__(self, value: Union[float, str, decimal.Decimal]):
     ctx = decimal.Context()
     ctx.prec = 20
     dec = ctx.create_decimal(repr(value) if isinstance(value, float) else value)
+    if dec == 0:
+      dec = decimal.Decimal(0)
     self.value = dec.normalize().to_eng_string()
     self.value = self.value.replace('+', '')
     self.value = self.value.replace('E', 'e')
diff --git a/tools/perf/pmu-events/metric_test.py b/tools/perf/pmu-events/metric_test.py
index 8acfe4652b55..0221ac746ec2 100755
--- a/tools/perf/pmu-events/metric_test.py
+++ b/tools/perf/pmu-events/metric_test.py
@@ -4,6 +4,7 @@ import unittest
 from metric import Constant
 from metric import Event
 from metric import Expression
+from metric import Function
 from metric import ParsePerfJson
 from metric import RewriteMetricsInTermsOfOthers
 
@@ -65,6 +66,16 @@ class TestMetricExpressions(unittest.TestCase):
     after = before
     self.assertEqual(ParsePerfJson(before).ToPerfJson(), after)
 
+  def test_ParseAggrNr(self):
+    before = 'aggr_nr(UNC_CHA_CLOCKTICKS)'
+    self.assertEqual(ParsePerfJson(before).ToPerfJson(), before)
+
+    before = 'a / pcu_0@UNC_P_CLOCKTICKS@ * aggr_nr(pcu_0@UNC_P_CLOCKTICKS@)'
+    self.assertEqual(ParsePerfJson(before).ToPerfJson(), before)
+
+    before = 'a / (b / aggr_nr(c))'
+    self.assertEqual(ParsePerfJson(before).ToPerfJson(), before)
+
   def test_IfElseTests(self):
     # if-else needs rewriting to Select and back.
     before = r'Event1 if #smt_on else Event2'
@@ -160,6 +171,35 @@ class TestMetricExpressions(unittest.TestCase):
     after = '0 * SLOTS'
     self.assertEqual(ParsePerfJson(before).Simplify().ToPerfJson(), after)
 
+    # Constant folding for non-add/sub operators and simplified lhs.
+    self.assertEqual((Constant(2) * Constant(3)).Simplify().ToPerfJson(), '6')
+    self.assertEqual((Constant(6) / Constant(4)).Simplify().ToPerfJson(), '1.5')
+    self.assertEqual((Constant(7) % Constant(4)).Simplify().ToPerfJson(), '3')
+    self.assertEqual((Constant(1) < Constant(2)).Simplify().ToPerfJson(), '1')
+    self.assertEqual((Constant(1) > Constant(2)).Simplify().ToPerfJson(), '0')
+    self.assertEqual((Constant(2) & Constant(3)).Simplify().ToPerfJson(), '1')
+    self.assertEqual((Constant(2) & Constant(0)).Simplify().ToPerfJson(), '0')
+    self.assertEqual((Constant(0) | Constant(5)).Simplify().ToPerfJson(), '1')
+    self.assertEqual((Constant(2) ^ Constant(3)).Simplify().ToPerfJson(), '0')
+    self.assertEqual((Constant(2) ^ Constant(0)).Simplify().ToPerfJson(), '1')
+    self.assertEqual((Constant(1) / Constant(0)).Simplify().ToPerfJson(), '1 / 0')
+    self.assertEqual(ParsePerfJson('(0 if 1 else b) + a').Simplify().ToPerfJson(), 'a')
+    self.assertEqual(ParsePerfJson('(1 if 1 else b) * a').Simplify().ToPerfJson(), 'a')
+
+    # Constant folding in Function.Simplify().
+    self.assertEqual(ParsePerfJson('d_ratio(6, 4)').Simplify().ToPerfJson(), '1.5')
+    self.assertEqual(ParsePerfJson('d_ratio(6, 0)').Simplify().ToPerfJson(), '0')
+    self.assertEqual(ParsePerfJson('min(3, 5)').Simplify().ToPerfJson(), '3')
+    self.assertEqual(ParsePerfJson('max(3, 5)').Simplify().ToPerfJson(), '5')
+
+  def test_FunctionEquals(self):
+    f1 = Function('f', Event('a'))
+    f2 = Function('f', Event('a'), Event('b'))
+    self.assertFalse(f1.Equals(f2))
+    self.assertFalse(f2.Equals(f1))
+    self.assertTrue(f1.Equals(Function('f', Event('a'))))
+    self.assertTrue(f2.Equals(Function('f', Event('a'), Event('b'))))
+
   def test_RewriteMetricsInTermsOfOthers(self):
     Expression.__eq__ = lambda e1, e2: e1.Equals(e2)
     before = [('cpu', 'm1', ParsePerfJson('a + b + c + d')),
-- 
2.56.1.915.g69d5ec7298-goog

