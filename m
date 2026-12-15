Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377457;
	b=LveAnz15uAXYGn9OVF643WSq+GqVY35QQZk90QNtMxOy6kDO08FPlJy8F3thfZ6D7qxc
	 3bGotlDnYav8HpVB2agaSXM7zX4NYcImIakMxQeMJYqdk1K34bgowdq5tf7rqKEaBxFlt
	 Ief8pn3JfDU0JiYveZKNuALHi7nQQzYCwaNp6BGl31t8amvJ5sd7vS85Z2WL40SLJknUd
	 aN9BfOdSsVbC/a0i9t0whh1iB0gQUYlu5NTEgHZiz0MlWrEzgLERAsYml2hiHuEjT2xPQ
	 JtTJai84LGlu107b8UpotEscnSORIzwGboxiiJuBPouSHu6S9B0VpwAsfcECQ0A0+lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SbjkqiOWbnuXg/XOj2NnkK0+6jW5VuiTgULCtqBt2OE=;
	b=aAfoxs06ugJzmD2EFPmTL9tsTRqIrT6PE1yT9fhqh2JPxH9YIKONHDFBrN+WG1hRFIx3
	 Q6isBAn7ggHH54/T7aduOEUuiy4Hz8THt0hvia/3myiKHN31l2ptpAAbJ567brLeXbHHU
	 ZLKClUe97vWMezauEFM/6taxmZPvliSj1e253WsuWhHy5LNcfaCqcNSF7l6CBY0SkwCoC
	 bjfrYe5dS5GpOreD2xfkdEOqSELIWW7f52oUz264NuxfbugBtxsiHvbHRjYzdX7EqLCaT
	 Tvj++QvHmFA8gDs8ZmqrN6uAP63mlDfv7qZhKTbbfE31kwWLsGuzAzDdlPytfjTrQIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjK0BOMF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFCF606A327;
	Tue, 15 Dec 2026 23:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjK0BOMF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797377457;
	b=febsPSyyJSfKHw/WOxFQ2ZbMIBBECuX8c5zrqcin39avJ3BWbamsioa6vIo5x4UE5Rdz
	 Cglb+7lhZIaeKsissqta9cPXrZLwGtiazWe/YC7YetC6fDwtafJyutQINIiVMENjpgM5h
	 JTLRw7O3/d6aLPqGiJktCtvVowRmKMIPfjwx75rDJZCpRKjzlH48CBKiqpEtI0VEB1k+d
	 /nn/s/0otlt2L6n8BsPTGgU/1Z/TuT2doqxKf2QfyyfZCgiiK7Q5negqzBBMJRNFJVsIO
	 +xJqftfIdVcucThQUjAlSM7jsvgA6g2Xa/gG8O43O1G9VQcRdo5i2nKAEb2XtNlDGsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797377457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SbjkqiOWbnuXg/XOj2NnkK0+6jW5VuiTgULCtqBt2OE=;
	b=L4QE48PkVYuIRaz3c4ZSr82Q5hEndMRTpm1EP3hJbOp2gyiMkOE0WGRm7fz0hkLG7qLz
	 fQMxQEn2fqbD7mClaBCZQ88NpMb4F/Zzl12tYPgHGTA099EqLNaSyL1koE8fCBfOo+Yy/
	 nLfTR+NyoOFA/wZohkRb1n1PL6qcrsvASAe7vOPQuMX16perFhaEAT8hRq/V2qCUCudTA
	 ukknw0TxarsyjPi2PeySazZ0vIpkN2zfygARGX4hSam2xGmdqq1XjBwReXWQWbNQIOKuF
	 sXraD3g3U7I1o8jlMbsPFs0Edy6tIp04YBJ/IZTRI4iXVqAtayy3Z9xvfKe90ZWjIag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE7A71F01565;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377457;
	bh=SbjkqiOWbnuXg/XOj2NnkK0+6jW5VuiTgULCtqBt2OE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DjK0BOMFCjIQL3M/P1d3YdSYOC/kiZVanu3b8fgsiN1yqWePH6BCY8WVHIruJziqE
	 i7IZHIfkziT1VYNvdwXHtotYTdl1m2V31K4wfcAEjgKWUUzk71TifgjOU7Xg7E1xOB
	 U/vZpSPVqhUjnC7gR/zL68ljWOp+2fhg0E49ehQPPqShiREg2iR6cCWdGFU8WEH2U+
	 ZHuuKzn953MaQrLnBpECErw/TnCWp6DSFz52CAgjcIRmUfndTvo7Ga4kzzbYrSsO+/
	 E3IFGbxrZwxwtzx7B1F23Ln44W7z/oOnSgmtjEfBjD/F6u00WhFl6BAc62rPwUHo6C
	 M1IzR8jddb/cA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3D6DF543CF;
	Tue, 15 Dec 2026 23:30:56 +0000 (UTC)
From: Colton Pawielski via B4 Relay <devnull+colton.pawielski.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 23:30:57 +0000
Subject: [PATCH 2/6] sh: fpu: Return an exact infinity from float32_mul()
 and float64_mul()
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
Message-Id: <20261215-upstream-sh-fpu-emu-v1-2-1700e70bfe12@gmail.com>
References: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
In-Reply-To: <20261215-upstream-sh-fpu-emu-v1-0-1700e70bfe12@gmail.com>
To: linux-sh@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>, 
 Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 Colton Pawielski <colton.pawielski@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797377455; l=2334;
 i=colton.pawielski@gmail.com; s=20261021; h=from:subject:message-id;
 bh=JbZVeTSm8/DIPHoLwEc0ZFrUTBeiNqvPp/wYX1BcimE=;
 b=46OfrOGqZyZ9hGRMp55vGHvXm78fIhpLBhWCt+2MwRMeux6N1+RjcnPQ1PXQ3VFHET473oke2
 zshpQcKi1pVC4Z5RNsUSeWwmtI2L4rOkYMsaTDXf0Owcxx5XeNSva9L
X-Developer-Key: i=colton.pawielski@gmail.com; a=ed25519;
 pk=QFoKkkRiV70QY509+evUr/DtmgPqjU3fLV0TaScMuE4=
X-Endpoint-Received: by B4 Relay for colton.pawielski@gmail.com/20261021
 with auth_id=1266
X-Original-From: Colton Pawielski <colton.pawielski@gmail.com>
Reply-To: colton.pawielski@gmail.com
Content-Transfer-Encoding: 7bit

From: Colton Pawielski <colton.pawielski@gmail.com>

When one operand of an emulated fmul is infinite and the other is
subnormal, float32_mul() and float64_mul() build the infinite result
with roundAndPackFloat32/64(zSign, 0xff/0x7ff, 0). The rounding
routines treat that exponent as an overflow: they raise the overflow
and inexact flags, and in round-to-zero mode return the largest finite
number instead of infinity. IEEE 754 defines the product of an
infinity and a nonzero finite number as an exact infinity, with no
flags raised.

Return packFloat32/64(zSign, 0xff/0x7ff, 0), as float32_div() and
float64_div() already do for an infinite dividend.

The emulation currently always rounds to nearest (the rounding mode is
read from the wrong FPSCR bits, fixed by the next patch), so today only
the spurious overflow and inexact flags show; with the rounding mode
read correctly, round-to-zero would also return the wrong value.

Tested on an SH7751R (I-O DATA LANDISK): fmul of a subnormal and an
infinity, in both precisions and both rounding modes, now gives
infinity with no flags raised, matching QEMU's SH-4 FPU.

Fixes: c8c0a1aba9fa ("sh: Support denormalization on SH-4 FPU.")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
---
 arch/sh/kernel/cpu/sh4/softfloat.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/sh/kernel/cpu/sh4/softfloat.c b/arch/sh/kernel/cpu/sh4/softfloat.c
index 42edf2e54e85430b1df930625cb0378d48711bc0..ef90928b592dd67c9448d75ffa3ae281423526a2 100644
--- a/arch/sh/kernel/cpu/sh4/softfloat.c
+++ b/arch/sh/kernel/cpu/sh4/softfloat.c
@@ -847,7 +847,7 @@ float32 float32_mul(float32 a, float32 b)
 		normalizeFloat32Subnormal(bSig, &bExp, &bSig);
 	}
 	if ((bExp == 0xff && bSig == 0) || (aExp == 0xff && aSig == 0))
-		return roundAndPackFloat32(zSign, 0xff, 0);
+		return packFloat32(zSign, 0xff, 0);
 
 	zExp = aExp + bExp - 0x7F;
 	aSig = (aSig | 0x00800000) << 7;
@@ -887,7 +887,7 @@ float64 float64_mul(float64 a, float64 b)
 		normalizeFloat64Subnormal(bSig, &bExp, &bSig);
 	}
 	if ((aExp == 0x7ff && aSig == 0) || (bExp == 0x7ff && bSig == 0))
-		return roundAndPackFloat64(zSign, 0x7ff, 0);
+		return packFloat64(zSign, 0x7ff, 0);
 
 	zExp = aExp + bExp - 0x3FF;
 	aSig = (aSig | 0x0010000000000000LL) << 10;

-- 
2.47.3


