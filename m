Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846978;
	b=Xs6ZI6cFEKOVjTKX2XLEiCKvX9r2DYVGxxJ04Qdcne+y3LB7ua5iK63L/2qpPZ/OFwl0
	 bgpUPdwxoP7AJyoRQ9HTTTQX/VaGzRqjp0TYAJnFjjLLgmtklbHvJI825pj+YnPcA5bNC
	 CyvfAkk3JFBcC+4JpqFUH58CHxeSuQbLineLkOw8t5n1MEsA5j1spB3KLXtJfwDqw+8Jw
	 AKckKuOoNDYC+Hz2lm/A9ip8ncAGqRdi2aa0LnCz1dK8akHelszIxFcPt1IQm7mSSRy7q
	 OoEMOo9BzRGKlKYrOjd+EQ8LkTPC71twubTIers6Rw0V1NKeys/iB06uWuwz6nRHPAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846978;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XirR6OSBtkNIJzxjjjs7ocrU+V4bcC6L+tP0ZHvXCM4=;
	b=0MZUAS3zOZN2Qd7OOLKVVUPvVlk5WC9iv49l+M2B+63DyaxcNsWWDBrvXhc/CKuxvbLk
	 I75jfsjNOHpTNtge9jN4kqdQRZnPfFA+wxDaBVuU3M///nef5GCld5vw59UDgedfq8QlZ
	 7QCP4FYiW8dEXSl2S9rWdDkQ4d0HqQh9Q0GOW/fHmE+tXe+FuQfYHmxUKtC9AfiUIhj8Y
	 Gm2TJQXjRl8Z4C9+bLxpigsFc53lFD9AExzRkpIQ21K1g+WdvI+esSQMX6/uNdCqAxh2T
	 +5gkvowhIAQwgAeEO3ZmCnP2KqznVNgpMuGi12RrLqcwwO8aESHqYVuL098R7HF9aDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blRl8sP0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A612C606A31A
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blRl8sP0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3107C1F000D9;
	Mon, 21 Dec 2026 09:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846978;
	bh=XirR6OSBtkNIJzxjjjs7ocrU+V4bcC6L+tP0ZHvXCM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=blRl8sP08GtnM/TSgiwbv/NHkP1g/d4Nil37hNhT/ElFSFWpbaN46yq37LwFTYcLd
	 Al69lJZWhyQIbMVXW2gFxQGWn/uOzdZjiQ3aFlhDeSmlN0nBxNWbkkZmXJ3DxO9rVq
	 Bm1vdbQtKLMTpHn9xLlj+z7vvSze8aUwVCWknesZNXxaAdW/PUYLM7NiXCUZeNWPn4
	 9V7tfOis9Az4aNsCJ6qoeZuKhOSLXs8aQXwUl7rsDQ2S4bQtrFv7KK/MNW27vhSHcx
	 ljJnLDJ1WaKAI+YzrfP6AO1WIaSlz93ONlxFK6jxU8HiwjPVTPLaSY79wPX16s56Tx
	 +1jTjU7nyIPQw==
Message-ID: <sashiko-outbox-281384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: (nct6683) Report the customer ID, add ASRock
 X670E Steel Legend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261221095341.3244348-1-killallthehumans@gmail.com>
References: <20261221095341.3244348-1-killallthehumans@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 09:56:17 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221095341.3244=
348-1-killallthehumans@gmail.com
