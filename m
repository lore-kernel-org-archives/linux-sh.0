Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894976;
	b=TkB1rvEsFn1FD69zO5p2n5wkRorySm/5YeXzFI7p/IusU2IghB4e5QfgGwwV6b2Yjtg2
	 jEqIh5DQ1AhU1b1v4WkbndPIQsGCjJFNeDFay0NWnkphGU0mdK8hsM258Ts4e/1qVix6z
	 KrJn7CfohMOUpj4CYdvJMeJDdHKBQBQwAsXXG9Cok1kWV0y+zEbIDQ8KVP34Z25NvTCGD
	 Rc3QpVGcvTsTAXL0X88LLOIlGEzePFhIU+Nuit2mjbTuAWG4RBoYjaoMiKTg7XCkKbJQ6
	 dg5sBJPCX6EAB/Sh5j2tDwJLydDPvhp3GSfvHx5I2revkpum8f6R+oUsI3G69j19O7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894976;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=jkdQkGvzRz3KjnzYoiHEHaNneuUeYCpCyjoRiOPNSB6/lrlnqh3NlnvfpSxZNF7aQ0BZ
	 WIKQPQnBxL2O2/iUhCzXdun9chEUVbKa3oEGunHDVw6Yb+D9ow0yjYL/b+72NlcoDOeaX
	 vjgmj/JNpv2+IAR9qAkyU9Khdqg7djoK6o1dN8+Jo9RNYjbdtU+kY9Uk4OyvZzqtlP82s
	 lIVnxbpE6EQz754ggrhrDFOFmrDXwxae1WP+TN9MKUnWkrMYB1tGozCpZMxff5QNScb3D
	 n1+yqfgXxlb+ZxyvfFhdPfPveHPHvPcIhCiRQ+ImidnMMiujjdyCwoe/litxhieY4hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=0QUeO2b8;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=BOPN3RqA;
	arc=none smtp.remote-ip=23.251.234.5
Received: from e234-5.smtp-out.ap-northeast-1.amazonses.com (e234-5.smtp-out.ap-northeast-1.amazonses.com [23.251.234.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BCA606A31A
	for <linux-sh@vger.kernel.org>; Thu, 10 Dec 2026 09:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BCA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=0QUeO2b8;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=BOPN3RqA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894975;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=0QUeO2b8c2YEFydfRcwGrR5UEDLxPnABM5jpZe/1hovc/rU9JHHCNGbirBZyx36y
	eWkR+6/pJUyInvmzp75OhxjOwIEr7/Ml3v3wpkYVJHUrQ7leXckhsnmLYPtgWuYW2Uk
	DV9V+uX2VShSeK4LvsZy9kjPYys3irx+FtZylysl91FhiicBC8neoex/2HowGe3rGCy
	VECELku8d8lxloRcAfZr8g867B8Dh/i9A1vC+J2WFXli0OpxSCpisZSF7JjjEaA3Js9
	Ev0Wn63tmEDQUnTMA71N40SnEgwH2ZNSOqWgTa7zR6jRnaYG0JkYlsBnTgbMePdQfxo
	jSUaCgkEdw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894975;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=ebBcRQ8d3Qo3CgcKZS7JltJbckjYv2JR2aLT7mk9jOI=;
	b=BOPN3RqAAVmmDe+EzOpeWpUZDyhRDmJnZ1ubTLHvXX7hVoZiIGHrcb+pvpcoU3Bw
	xNPIMo1FYWekYOLpucmcQ4Q8LtMHQWwm8ItSnQifnTs/ULOWZ2pjFgWwbm3z7K58m6d
	LlR52SXjmr5UH3o6SvXaw3esu7I7LQS/n9vdc9OY=
From: Customer Care <care@chinamailservice.com>
To: linux-sh@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8C?=
X-Mailing-List: linux-sh@vger.kernel.org
List-Id: <linux-sh.vger.kernel.org>
List-Post: <mailto:linux-sh@vger.kernel.org>
List-Help: <mailto:linux-sh+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sh+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sh+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sh+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f496513-177e1a16-55e6-4d57-83d8-7e1e24b27262-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:29:35 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.5

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8D
