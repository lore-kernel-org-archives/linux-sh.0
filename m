Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377458;
	b=an1el6UZEbc8q2Xgn5gXYgjR5nFBzUtf3eFaI9XazwXv+rZ0iGZTyED6/vdqT4RL4KU6
	 XzxXg2u1INUKWPLAUCUmcQcuhIrv0z1ccqLYErwjqcbFO797/S++4w1HkYUJVh+ns4ZYP
	 gz6u9KCf96UIIvaP8OcMKXk9QnbXHLc1vQmmHPXsNjokhxTwKGLEptbokwtUAGeT/QJKU
	 DxpqhfTSdsSQjJqoOol0QHgIY+yN4WP8NA8VjqDmaV5VH5ThIXo2ogUOUCAm0rwtKLulI
	 7tjrSIflT2u4skNA6AeeEStsS/TtWbS49XxajNA/Uf0dzhQFdIawwHS5/zronYp2XJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377458;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7DSjIzaSrg4Oe587gDpeB4RXEBcZJdp+rj6E3zALJ4M=;
	b=twlUUd8Dw8l0GgXhJdgfEJFGAgzyJo21IAkf2NHCGeTEYrzBa4ghLhfHBx64yuu8uheG
	 EPY7sUIfEbyeUYI2m0imB1vbPFahWIlQ0bhe8+sMU7WS+T7sxbhZ9nP5GxlStQ6SGJ8J3
	 hpOinoMU5Vu7RCIMgfd281Oxkhv9eC8m8hXNdxFTrptQESvKTsgDS3YLdCvwyIlKItXRX
	 N789VhE1baiwynNrGAS4PYwmhJoZDa07hIqAqNvu68iO9itG1fqu5loAp30NlIv3YHye5
	 J4d+lTj0zy63EOiPYYSEdcgaWCIH55oEf739ZeQU2qSrwtKH7SU7V4QY3JUZEvv24JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WWIUvX/Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C5C606A33D;
	Tue, 15 Dec 2026 23:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWIUvX/Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797377458;
	b=Jhup1D0kQ9UIqFE+lHD6Rvf5MGSyeLcB4FfgT6xSQZ5ZzqDULHYNHrJ4kJm9Wp4ePLhc
	 Q46rnWkVbaAhG6KshIQRiHcwdEGPSHdIove//8prBNH2PcE+rbgHw+ytDbK3ZEc0Tp77b
	 p11bxVUK8oXmBaDuYCwefSl/8qRevBPrTYGI1C1Jsnr84odEhCVk4aL5Y63DclHzdhxXd
	 DsXRH3VweP/kSG1q/GypApOOB2yn6wJdKkJzz0OZqVfQ2fqCophhqr/5/25f3Yokfz/If
	 LE85hh9+vCgYNIpXjrZQeFxHl1B4X0CMdXZmwxzBVPRAAvQYox4pMUnnkO6B8957euQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797377458;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7DSjIzaSrg4Oe587gDpeB4RXEBcZJdp+rj6E3zALJ4M=;
	b=O6bFN+qa0U+WyEgbUev6T+3d3/IVpSPeM6m5MPxp3D3ZksCokYEOZxOLS37lJgaaUm1P
	 tIYRjgHf+7PtooxbtH4G7lE0DCDRl3+GB7bskZrlUowGHg7cpw+n9c5NQyvIMI5k0ZMSd
	 LiAkfhupWLpF7821polydsDuUFUNJtaV+OY07SxqfN163AmF+DvMdfo2TVKQ9n31KOUUm
	 JNVv4WDfOlDx96fz9rctct8sF1ESaRZgjSAK1DwFxt5ILkCDuZEcNdNQGp955YFdK5fHQ
	 JXaRBK8/xz2mH9T3cRf8Og5dmMdXTIYoyqyCtPup1sKJQPzd9Wf2CcGUeufEoqLNhTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E2D321F01566;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377458;
	bh=7DSjIzaSrg4Oe587gDpeB4RXEBcZJdp+rj6E3zALJ4M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WWIUvX/Z5qnCSbupae+fY8HW3PPeAsUmx+//nxaFR8Ybhsdd+hrgZrh34nbv1GgHX
	 TyWLCNNZ1vPpQSOCfmBJ6yPbrPITLsKgvexB6g1gVJt2hov35RDfxW2mwrpg8vHmaV
	 7UyODH//rd5iisqC3VviHbUqF5iexaV+zSWX5iFCNfpBnlAR3eErdFfVsTEmPm9so8
	 Ew2jVbk1w7hrZSj62DdjKiGkX9xSiBN5JlEHivNL9eBuDnhqgbswYzgf6T8e59vdSb
	 n94pkNjSCSJFDDUZnFAEqGQd0iHzznZqfTKt9u9H9QvCrpP9ZXLQeAq3/uZj2JNlFt
	 rFH0+AjlV0Vbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70B8D543D3;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
From: Colton Pawielski via B4 Relay <devnull+colton.pawielski.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 23:30:58 +0000
Subject: [PATCH 3/6] sh: fpu: Take the rounding mode from FPSCR.RM
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-upstream-sh-fpu-emu-v1-3-1700e70bfe12@gmail.com>
References: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
In-Reply-To: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
To: linux-sh@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>, 
 Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 Colton Pawielski <colton.pawielski@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797377455; l=3068;
 i=colton.pawielski@gmail.com; s=20261021; h=from:subject:message-id;
 bh=rEqYVuau2Tlyso9bfpvNfZA+epQW2ul6ql24dSlGmrw=;
 b=7JOYmwdsbesuTzZMaldXWu77AaikXamd1wAMaWR9HraQk1/NbITt3tkaZJfDlaiG9lSxWQ/qv
 7e3vA+R6/ZkAODC+OJthdGIKefuNSU5dHmslOifymwmz9SWWDb+h+HQ
X-Developer-Key: i=colton.pawielski@gmail.com; a=ed25519;
 pk=QFoKkkRiV70QY509+evUr/DtmgPqjU3fLV0TaScMuE4=
X-Endpoint-Received: by B4 Relay for colton.pawielski@gmail.com/20261021
 with auth_id=1266
X-Original-From: Colton Pawielski <colton.pawielski@gmail.com>
Reply-To: colton.pawielski@gmail.com
Content-Transfer-Encoding: 7bit

From: Colton Pawielski <colton.pawielski@gmail.com>

The SH-4 FPU error emulation rounds according to
float_rounding_mode(), which reads FPSCR_ROUNDING_MODE(fpscr). That
macro extracts bits 21:20, which are FPSCR.FR and FPSCR.SZ; the rounding
mode, FPSCR.RM, is bits 1:0. FR and SZ are normally 0, so every
emulated instruction (fadd, fsub, fmul, fdiv, fcnvds, ...) rounds to
nearest even when the task has selected round to zero, and the result
is then one ulp larger in magnitude than the hardware and IEEE 754
give.

Read bits 1:0. With the rounding mode read correctly, the sign of an
exact zero difference in subFloat64Sigs() and subFloat32Sigs() would
change: they return -0 when the mode is FPSCR_RM_ZERO, a value
carried over from SoftFloat's float_round_down when the code was
ported. IEEE 754 gives +0 for x - x in every mode except rounding
toward negative infinity, which the SH-4 FPU does not have, so return
+0 unconditionally.

Tested on an SH7751R (I-O DATA LANDISK): for 2000 subnormal operands
each of fadd, fmul, fdiv (single and double), fcnvds and fcnvsd, in
both rounding modes, the emulated results and IEEE exception flags now
match QEMU's SH-4 FPU, which computes subnormals directly; before,
about half of the inexact round-to-zero results were one ulp too
large. x - x of a subnormal gives +0 in both modes.

Fixes: c8c0a1aba9fa ("sh: Support denormalization on SH-4 FPU.")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
---
 arch/sh/include/cpu-sh4/cpu/fpu.h  | 2 +-
 arch/sh/kernel/cpu/sh4/softfloat.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/sh/include/cpu-sh4/cpu/fpu.h b/arch/sh/include/cpu-sh4/cpu/fpu.h
index 29f451bfef19b45db322296b21595ed7f4055aa1..4ed83a0c1015cb664495240d594d8cd3eb8cf4a7 100644
--- a/arch/sh/include/cpu-sh4/cpu/fpu.h
+++ b/arch/sh/include/cpu-sh4/cpu/fpu.h
@@ -23,7 +23,7 @@
 #define FPSCR_CAUSE_ERROR 	(1<<17)
 
 #define FPSCR_DBL_PRECISION	(1<<19)
-#define FPSCR_ROUNDING_MODE(x)	((x >> 20) & 3)
+#define FPSCR_ROUNDING_MODE(x)	((x) & 3)
 #define FPSCR_RM_NEAREST	(0)
 #define FPSCR_RM_ZERO		(1)
 
diff --git a/arch/sh/kernel/cpu/sh4/softfloat.c b/arch/sh/kernel/cpu/sh4/softfloat.c
index ef90928b592dd67c9448d75ffa3ae281423526a2..0e101d44f84d88d772e686e108fbdac9814e65f5 100644
--- a/arch/sh/kernel/cpu/sh4/softfloat.c
+++ b/arch/sh/kernel/cpu/sh4/softfloat.c
@@ -246,7 +246,7 @@ static float64 subFloat64Sigs(float64 a, float64 b, flag zSign)
 		goto aBigger;
 	if (aSig < bSig)
 		goto bBigger;
-	return packFloat64(float_rounding_mode() == FPSCR_RM_ZERO, 0, 0);
+	return packFloat64(0, 0, 0);
       bExpBigger:
 	if (bExp == 0x7FF) {
 		return packFloat64(zSign ^ 1, 0x7FF, 0);
@@ -476,7 +476,7 @@ static float32 subFloat32Sigs(float32 a, float32 b, flag zSign)
 		goto aBigger;
 	if (aSig < bSig)
 		goto bBigger;
-	return packFloat32(float_rounding_mode() == FPSCR_RM_ZERO, 0, 0);
+	return packFloat32(0, 0, 0);
       bExpBigger:
 	if (bExp == 0xFF) {
 		return packFloat32(zSign ^ 1, 0xFF, 0);

-- 
2.47.3


