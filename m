Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570239;
	b=KC6f44kFLzHi2KKEWGX8dXtEPVpNDIPizNJ2L8nMXjUbay0U9vu8oWXfXBh9dVjy6KcF
	 +qohLtVHVV7/AESyYEAOIN4YJklL89tpzM6Ommo3WRDpE6uBkBGtqxAy3rPxB8zqd/5dc
	 L7cDtdhqUF/xk+ngJDD533D8+t22M+f8xkFRFmtflSA7+dvf70Hvz57Q7d+YJc7Tz8s9g
	 vtlPLBZXgQiTfBbktCOWFUnglZEw7gtALoeuTcrAvLnaFL3DqC+2YkwMWvxPoJU9AwAFv
	 9AK3MSY4oSniDl41ww3NFeP4jLnPDWOPM9guJJKLFN7+F14gvBodTmIHf7ItCosD3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570239;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kEYY4BtTcZtjWJ1RqnAdtz/q2h/yWHwjE0U55FpPVkY=;
	b=3QXhkRZ4U3R90XK5d4PhvJ2sj/DWFjuTj9dnWyUDqUMMCFXflrjMB0Vg/m6mt1TgR+Yn
	 GdIs1WeRHCt2rQibQCWKiCoQdupbU8zfRm2dru1kZrPZNHtozTUF5LH2ePzdVOpUU4UCp
	 dqYwCu924eNBd4fv8Rvwamlv63r5itNuJs/KwB6h4MIX8vcxtXLhmjlvEeQaMn7KS0mwl
	 D7dUxKhfzhmP0OzzZsrrAV3r750oMTtsqBB3qEJGmP7WJEDR5qTJeMiTrtmGeKKWi4B+U
	 wrkM77bydQBHO6NKqsyNtxV4iiJ/uhWzTyNE2sJ7NJF7bOuZ38GKiFjR/slw6FK+rAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="H/lrOp/7";
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A79E606A32C
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 05:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A79E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=H/lrOp/7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797570236; x=1797829436;
	bh=kEYY4BtTcZtjWJ1RqnAdtz/q2h/yWHwjE0U55FpPVkY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=H/lrOp/7QFKoMdEjW/6xhP1iX21/LmTGMl1Hs45dorrgwWRnE6JwBM3SgDlMwXWPC
	 +icbUmfgfFzZxRNT6C8PtFIJGO3CgArXr7NQ3fsJE3CrU80V/GQK0XEyX6BdoeQrJV
	 MG5Y9ZG01gkGeKr6PE6qZXsFJXk1F+HBCIOS8LujF6Z3gK6bsi4D3jCIXP3vp4kWSK
	 VbatKEFgzXmVr84NENT+fgRUWFQl3nVeFJzQF9PhIgNuhhSiCSdt8JaRuEV3UNtsIH
	 hgrD397WxmI8uZz0awOI8WSMwArifTGq8JCxw7/tVQB/zFBsNifbNwo7imZVYsrsNx
	 OLiW280GXi2dw==
Date: Fri, 18 Dec 2026 05:03:49 +0000
To: =?utf-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Nikita Dubrovskih <testname142@gmail.com>, Jonathan Corbet <corbet@lwn.net>, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, "mfthesun@vivaldi.net" <mfthesun@vivaldi.net>
Subject: Re: [PATCH 1/2] hwmon: (honor-fmi) Pass a four-byte buffer to \GFNS
Message-ID: <A6he5oQYLLwWJLHB_FcidqcFP-36ST0V57ifnL4yDaF2lrF5SvxGpdz3dgktCFyiRR8dxbMIiUQiC5M2BD1w9P9kq5_QdQdl4TySSjfLnYA=@protonmail.com>
In-Reply-To: <20261217194316.20917-2-christophm30@gmail.com>
References: <20261217194316.20917-1-christophm30@gmail.com> <20261217194316.20917-2-christophm30@gmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 87fab63f8b5be68a4210e90152de579f75474f0d
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Tested on the MateBook 16 (CREM-WXX9, BIOS 2.32)  and 7.3.8, plus a
local DMI entry for it. With the four-byte argument both fans match
the EC fan registers read directly, about 2960/2870 RPM idle and
3270/3150 RPM under load, and there were no ACPI errors during the
test.

Tested-by: Eren =C3=96zen <erenozen@protonmail.com>

